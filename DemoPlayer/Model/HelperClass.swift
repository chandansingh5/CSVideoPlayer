//
//  Helper.swift
//  DemoPlayer
//
//  Created by Chandan Singh on 10/11/16.
//  Copyright © 2016 Chandan Singh. All rights reserved.
//

import Foundation

struct PlayerList {
    var name: String?
    var identifier: String?
    init(name: String, identifier:String) {
        self.name = name
        self.identifier = identifier
    }
}

class PlayerListData {
    func getPlayerList() -> [PlayerList] {
        let player = ["AV Player", "Movie Player", "VLC Player"]
        let storybord = ["avController","mpController","vlcController"]
        return player.indices.map {
            PlayerList(name: player[$0], identifier: storybord[$0])
        }
    }
}

struct VideoList {
    var heading : String
    var items : [String]
    init(title: String, objects : [String]) {
        heading = title
        items = objects
    }
}

class VideoSectionsData {
   
    /* VLC support video list */
    func getVLCPlayListFArrayFromData() -> [VideoList] {
        var sectionsArray = [VideoList]()
        let DownloadUrl = VideoList(title: "Offline videos", objects: ["trailer_720p.mov"])
        let liveUrl = VideoList(title: "Online videos", objects: [
            "https://download.blender.org/peach/bigbuckbunny_movies/BigBuckBunny_320x180.mp4",
            "https://download.blender.org/peach/bigbuckbunny_movies/BigBuckBunny_640x360.m4v"
        ])
        sectionsArray.append(DownloadUrl)
        sectionsArray.append(liveUrl)
        return sectionsArray
    }
    
    /* AVPlayer support video list */
    func getAVPlayerPlayListArrayFromData() -> [VideoList] {
        var sectionsArray = [VideoList]()
        let DownloadUrl = VideoList(title: "Offline videos", objects: ["trailer_720p.mov"])
        let liveUrl = VideoList(title: "Online videos", objects: [
            "https://download.blender.org/peach/bigbuckbunny_movies/BigBuckBunny_320x180.mp4"
        ])
        sectionsArray.append(DownloadUrl)
        sectionsArray.append(liveUrl)
        return sectionsArray
    }
}