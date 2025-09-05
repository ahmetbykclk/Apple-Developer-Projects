# ScoreKeeper - Game Score Tracker

A comprehensive SwiftUI application for tracking scores in multiplayer games. Features customizable game settings, round management, and automatic winner detection with a clean, intuitive interface.

## Screenshots

<div style="display: flex; gap: 10px; flex-wrap: wrap;">
    <img src="./Screenshot1.png" width="300" alt="Game Setup">
    <img src="./Screenshot2.png" width="300" alt="Score Tracking">
</div>

## Features

- **Multiplayer Support**: Track scores for multiple players simultaneously
- **Game Settings**: Configure starting points, max rounds, and winning conditions
- **Round Management**: Track current round and automatically end games
- **Winner Detection**: Automatic winner identification with crown indicators
- **Score Adjustment**: Use steppers to easily adjust individual scores
- **Game States**: Setup, playing, and game over states with appropriate UI
- **Player Management**: Add players and customize their names

## How It Works

1. **Setup Phase**: Add players, configure game settings, and set names
2. **Start Game**: Begin tracking with configured starting points
3. **Track Scores**: Use steppers to adjust player scores during gameplay
4. **Round Management**: Advance rounds and monitor game progress
5. **Auto-Win Detection**: Game ends when winning conditions are met
6. **View Results**: See winners with crown indicators and final scores

## Technical Details

- **Platform**: iOS 15.0+
- **Language**: Swift
- **Framework**: SwiftUI
- **Architecture**: MVVM with state management
- **Key Concepts**: Game states, Grid layout, Stepper controls, conditional UI
- **Target**: iPhone (Portrait orientation)

## Setup Instructions

1. Open `ScoreKeeper.xcodeproj` in Xcode
2. Select your target device or simulator
3. Build and run the project (⌘+R)
4. Start tracking your game scores!

## Requirements

- Xcode 13.0 or later
- iOS 15.0 or later
- Swift 5.5 or later

## About

This project is part of Apple's "Develop in Swift Tutorials" series. It demonstrates:

- **State Management**: Complex game state handling with enums
- **Grid Layout**: Using Grid for organized data display
- **Conditional UI**: Different interfaces based on game state
- **User Controls**: Steppers, toggles, and buttons for interaction
- **Game Logic**: Score tracking, winner detection, and round management

## Author

Created by Ahmet Büyükçelik as part of Apple Developer Tutorials learning journey.

---

*Keep track of every point! 🏆📊*
