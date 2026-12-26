# CSVideoPlayer

A customizable iOS video player demo built with Swift 5. The app demonstrates
`AVPlayer` and `MobileVLCKit` implementations and includes a shared playback
overlay for controls.

![CSVideoPlayer demo](https://cloud.githubusercontent.com/assets/12164119/23505874/7dc4e5f2-ff6b-11e6-9475-95b243a23128.gif)

## Features

- AVPlayer playback
- MobileVLCKit playback
- Local and remote video support
- Play and pause controls
- Seek/rewind and progress slider
- Volume control
- Portrait and landscape layouts
- Fullscreen orientation controls
- Automatic player bar hiding
- Shared controls for the bundled demo implementations
- AirPlay volume integration

## Demo playback implementations

The demo includes three player selections:

| Implementation | Source | Description |
| --- | --- | --- |
| AV Player | `AVViewController.swift` | Uses `AVFoundation` and `AVKit` |
| Media Player | `MediaViewController.swift` | Uses an `AVPlayer`-based layer and shared overlay |
| VLC Player | `VLCViewController.swift` | Uses `MobileVLCKit` and `VLCMediaPlayer` |

The app ships with an offline `trailer_720p.mov` file and also includes online
sample videos.

## Requirements

- macOS with Xcode
- iOS 15.0 or later
- CocoaPods
- Swift 5

## Getting started

1. Clone the repository:

   ```sh
   git clone https://github.com/chandansingh5/CSVideoPlayer.git
   cd CSVideoPlayer
   ```

2. Install the CocoaPods dependencies:

   ```sh
   pod install
   ```

3. Open the workspace:

   ```sh
   open DemoPlayer.xcworkspace
   ```

4. Select a simulator or a connected iOS device and run the `DemoPlayer`
   scheme.

When the app launches, choose a player implementation, then choose an offline or
online video.

## Project structure

```text
DemoPlayer/
├── Controllers/
│   ├── AVViewController.swift
│   ├── MediaViewController.swift
│   ├── VLCViewController.swift
│   └── ChoseTableViewController.swift
├── Model/
│   └── HelperClass.swift
├── View/
│   └── PlayerOverlayVC.swift
├── Base.lproj/
└── Assets.xcassets/
```

## Customization

The shared player controls are defined in
`DemoPlayer/View/PlayerOverlayVC.swift`. Player-specific setup, progress updates,
seeking, and playback commands are implemented in the corresponding
controller under `DemoPlayer/Controllers/`.

To add or replace demo videos, update `VideoSectionsData` in
`DemoPlayer/Model/HelperClass.swift`.

## License

This project is available under the [MIT License](LICENSE).

