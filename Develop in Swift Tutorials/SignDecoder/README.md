# SignDecoder - Vision-Powered Sign Translation

An on-device text recognition experience that helps hikers decode trail signage. SignDecoder pairs Apple's Vision framework with the Translation API to highlight detected text, translate it instantly, and keep the UI aligned with the trail-inspired aesthetic.

## Screenshots

<div style="display: flex; gap: 10px; flex-wrap: wrap;">
    <img src="./Screenshot1.png" width="300" alt="Sign Gallery">
    <img src="./Screenshot2.png" width="300" alt="Bounding Boxes">
    <img src="./Screenshot3.png" width="300" alt="Translation Sheet">
</div>

## Features

- **Interactive Gallery**: 3×3 grid of trail signs with NavigationLink transitions
- **Vision Text Detection**: Highlights recognized characters with bounding boxes
- **Translation Sheet**: Uses the Translation framework to show localized text
- **Progress Feedback**: Inline `ProgressView` while recognition is running
- **Custom Trail Theme**: Shared background imagery with reusable view modifier
- **NavigationStack Flow**: Tapping a sign drills into detail + translation views
- **UIKit Interop**: Converts `UIImage` resources for Vision processing

## How It Works

1. **Browse Signs**: Choose any tile in the gallery to analyze its photo
2. **Detect Text**: Vision runs `RecognizeTextRequest` and draws bounding boxes
3. **Review Output**: Identified text appears in the Translation panel
4. **Translate**: Tap **Translate** to present an inline translation sheet
5. **Explore More**: Navigate back to decode another trail sign

## Technical Details

- **Platform**: iOS 17.0+
- **Language**: Swift
- **Frameworks**: SwiftUI, Vision, Translation
- **Architecture**: NavigationStack + modular views
- **Key Concepts**: Async Vision requests, overlays, custom modifiers, grid layout
- **Target**: iPhone (Portrait)

## Setup Instructions

1. Open `SignDecoder.xcodeproj` in Xcode
2. Select your preferred simulator or device
3. Build and run (⌘+R)
4. Tap a sign to decode and translate it

## Requirements

- Xcode 15.0 or later
- iOS 17.0 or later
- Swift 5.9 or later

## About

Part of Apple's "Develop in Swift Tutorials" series, focusing on:

- Vision-based text detection
- Translation framework integration
- Grid layouts and NavigationStack flows
- Shared visual themes via custom modifiers

## Author

Created by Ahmet Büyükçelik as part of the Apple Developer Tutorials journey.

---

*Read every trail sign in any language! 🏞️*

