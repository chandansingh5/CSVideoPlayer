//
//  MediaViewController.swift
//  DemoPlayer
//
//  Created by Chandan Singh on 10/8/16.
//  Copyright © 2016 Chandan Singh. All rights reserved.
//

import UIKit
import AVFoundation
import AVKit
import CoreMedia

class MediaViewController: UIViewController{
    
    private let mpPlayer = AVPlayer()
    private var playerLayer: AVPlayerLayer?
    private var timeObserver: Any?
    private var overlayVC: PlayerOverlayVC!
    var url: URL?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupMoviePlayer()
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        playerLayer?.frame = view.bounds
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.addOverlayView()
        mpPlayer.play() // Start the playback
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        mpPlayer.pause()
        self.overlayVC?.removeFromParent() // remove overlay
        if let timeObserver {
            mpPlayer.removeTimeObserver(timeObserver)
            self.timeObserver = nil
        }
    }
    
    // MARK: OverlayVC initialization
    func addOverlayView() {
        guard let overlay = storyboard?.instantiateViewController(withIdentifier: "AVPlayerOverlayVC") as? PlayerOverlayVC else {
            return
        }
        overlayVC = overlay
        self.addChild(overlayVC)
        self.view.addSubview(overlayVC.view)
        overlayVC.deleget = self
        overlayVC.didMove(toParent: self)
    }
    
    // MARK: AVPlayer initialization
    func setupMoviePlayer() {
        guard let url else {
            return
        }
        let playerLayer = AVPlayerLayer(player: mpPlayer)
        playerLayer.videoGravity = .resizeAspect
        playerLayer.frame = view.bounds
        view.layer.insertSublayer(playerLayer, at: 0)
        self.playerLayer = playerLayer
        mpPlayer.replaceCurrentItem(with: AVPlayerItem(url: url))
        timeObserver = mpPlayer.addPeriodicTimeObserver(
            forInterval: CMTime(value: 1, timescale: 60),
            queue: .main
        ) { [weak self] time in
            self?.updateProgress(time)
        }
    }

    private func updateProgress(_ time: CMTime) {
        guard
            let duration = mpPlayer.currentItem?.duration,
            duration.isNumeric,
            let overlayVC
        else {
            return
        }
        let totalDuration = Float(CMTimeGetSeconds(duration))
        let currentDuration = Float(CMTimeGetSeconds(time))
        if totalDuration > 0 {
            overlayVC.didTapedSwitch(totalDuration, currentDuration: currentDuration)
        }
    }
}

// MARK: - PlayerOverlayVCDelegate
extension MediaViewController : PlayerOverlayVCDelegate{
    
    func didPlayButtonSelected(_ isPlaying: Bool!) {
        if isPlaying == true {
            mpPlayer.play()
        } else {
            mpPlayer.pause()
        }
    }
    
    func didVideoSliderSliderValueChanged(_ totalDuration: Double!) {
        guard let totalDuration else {
            return
        }
        let timescale = mpPlayer.currentItem?.asset.duration.timescale ?? 600
        let seekTime = CMTime(seconds: totalDuration, preferredTimescale: timescale)
        if seekTime.isValid {
            mpPlayer.seek(to: seekTime)
        }
    }
}
