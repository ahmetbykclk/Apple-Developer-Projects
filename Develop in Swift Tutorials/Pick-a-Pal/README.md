# Pick-a-Pal - Random Name Picker

A SwiftUI application for randomly selecting names from a list. Perfect for games, decision-making, or any situation where you need to pick someone randomly. Features SwiftData integration for persistent name storage.

## Screenshots

<img src="./Screenshot.png" width="300" alt="Random Name Picker">

## Features

- **Random Selection**: Pick a random name from your list with one tap
- **Name Management**: Add names by typing and pressing enter
- **Persistent Storage**: SwiftData keeps your names between app launches
- **Delete Names**: Swipe to remove unwanted names from the list
- **Optional Removal**: Toggle to remove picked names automatically
- **Save/Load Lists**: Save and restore your name lists
- **Clean Interface**: Simple, intuitive design for easy use

## How It Works

1. **Add Names**: Type names in the text field and press enter
2. **View List**: See all your names in a scrollable list
3. **Pick Random**: Tap "Pick Random Name" to select someone
4. **Optional Removal**: Enable toggle to remove picked names
5. **Manage Names**: Swipe to delete or use save/load functions
6. **Persistent Data**: Your names are automatically saved

## Technical Details

- **Platform**: iOS 17.0+
- **Language**: Swift
- **Framework**: SwiftUI + SwiftData
- **Architecture**: MVVM with @Model data persistence
- **Key Concepts**: SwiftData, @Query, random selection, list management
- **Target**: iPhone (Portrait orientation)

## Setup Instructions

1. Open `Pick-a-Pal.xcodeproj` in Xcode
2. Select your target device or simulator
3. Build and run the project (⌘+R)
4. Start adding names and picking randomly!

## Requirements

- Xcode 15.0 or later
- iOS 17.0 or later
- Swift 5.9 or later

## About

This project is part of Apple's "Develop in Swift Tutorials" series. It demonstrates:

- **SwiftData Integration**: Simple @Model class with data persistence
- **Random Selection**: Using randomElement() for fair selection
- **List Operations**: Adding, deleting, and managing list items
- **User Preferences**: Toggle settings for app behavior
- **Data Management**: Save and load functionality for lists

## Author

Created by Ahmet Büyükçelik as part of Apple Developer Tutorials learning journey.

---

*Pick names randomly and fairly! 🎲👥*
