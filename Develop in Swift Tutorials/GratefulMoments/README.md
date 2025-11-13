# GratefulMoments - Gratitude Journal with Achievements

A SwiftUI gratitude journaling experience that celebrates daily wins with beautiful hexagon layouts, streak tracking, and collectible badges. Built with SwiftData for persistent storage, it keeps motivation high by visualizing progress and achievements.

## Screenshots

<div style="display: flex; gap: 10px; flex-wrap: wrap;">
    <img src="./Screenshot1.png" width="300" alt="Moments Path">
    <img src="./Screenshot2.png" width="300" alt="Moment Detail">
    <img src="./Screenshot3.png" width="300" alt="Achievements Tab">
</div>

## Features

- **Gratitude Path**: Dynamic hexagon layout that organizes moments along a winding path
- **Moment Capture**: Log titles, notes, and optional photos to remember meaningful events
- **Photo Support**: Stunning photo overlays with glassmorphism text treatments
- **Habit Streaks**: Flame streak indicator that celebrates consistency
- **Badge Collection**: Unlockable badges with custom artwork and congratulatory messages
- **Achievements Tab**: Horizontal badge gallery with locked/unlocked states
- **SwiftData Storage**: Persistent `Moment` and `Badge` models with @Query sorting and filtering
- **Accessibility Ready**: Dynamic type support and thoughtful layout adjustments

## How It Works

1. **Start Logging**: Tap the plus button to create a new grateful moment
2. **Add Details**: Enter a title, optional note, and attach a photo
3. **Build the Path**: Moments appear on a scrolling hexagon path with animated offsets
4. **Track Streaks**: View your current streak at the top of the moments feed
5. **Earn Badges**: Complete milestones like photo posts or consecutive entries
6. **Review Progress**: Open Achievements to browse unlocked and upcoming badges

## Technical Details

- **Platform**: iOS 17.0+
- **Language**: Swift
- **Frameworks**: SwiftUI + SwiftData
- **Architecture**: Data-driven views with custom layout components
- **Key Concepts**: @Query filters, custom shapes, scroll transitions, TabView
- **Testing**: `StreakCalculatorTests` validates streak calculations
- **Target**: iPhone (Portrait orientation)

## Setup Instructions

1. Open `GratefulMoments.xcodeproj` in Xcode
2. Select your target device or simulator
3. Build and run the project (⌘+R)
4. Optional: Run unit tests with ⌘+U to verify streak logic

## Requirements

- Xcode 15.0 or later
- iOS 17.0 or later
- Swift 5.9 or later

## About

This project is part of Apple's "Develop in Swift Tutorials" series. It demonstrates:

- **SwiftData Workflows**: Persisting related `Moment` and `Badge` models
- **Streak Mechanics**: Calculating daily streaks with reusable utilities
- **Badge Systems**: Managing locked/unlocked state with custom artwork
- **Custom Layouts**: Building hexagon-based views with localization support
- **Accessibility Mindset**: Supporting Dynamic Type and content unavailable states

## Author

Created by Ahmet Büyükçelik as part of Apple Developer Tutorials learning journey.

---

*Celebrate the good moments every day! ✨*

