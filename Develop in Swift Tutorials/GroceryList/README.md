# GroceryList - Smart Shopping List

A SwiftUI grocery list application with SwiftData integration. Features checkable items, persistent storage, and an intuitive interface for managing your shopping needs.

## Screenshots

<div style="display: flex; gap: 10px; flex-wrap: wrap;">
    <img src="./Screenshot1.png" width="300" alt="Grocery List">
    <img src="./Screenshot2.png" width="300" alt="Add Items">
</div>

## Features

- **Checkable Items**: Tap items to mark them as purchased
- **Visual Feedback**: Checkmarks and strikethrough text for completed items
- **Add New Items**: Quick text field to add groceries to your list
- **Delete Items**: Swipe to delete unwanted items
- **Reset Function**: Clear all checkmarks with one tap
- **Persistent Storage**: SwiftData keeps your list between app launches
- **Smart Validation**: Prevents adding empty items

## How It Works

1. **View List**: See all your grocery items in a clean list
2. **Check Items**: Tap the circle to mark items as purchased
3. **Add Items**: Type new items in the bottom text field and tap Add
4. **Delete Items**: Swipe left on items to delete them
5. **Reset List**: Tap Reset to uncheck all items
6. **Persistent Data**: Your list is automatically saved

## Technical Details

- **Platform**: iOS 17.0+
- **Language**: Swift
- **Framework**: SwiftUI + SwiftData
- **Architecture**: MVVM with @Model data persistence
- **Key Concepts**: SwiftData, @Query, List operations, safeAreaInset
- **Target**: iPhone (Portrait orientation)

## Setup Instructions

1. Open `GroceryList.xcodeproj` in Xcode
2. Select your target device or simulator
3. Build and run the project (⌘+R)
4. Start building your grocery list!

## Requirements

- Xcode 15.0 or later
- iOS 17.0 or later
- Swift 5.9 or later

## About

This project is part of Apple's "Develop in Swift Tutorials" series. It demonstrates:

- **SwiftData Basics**: Simple @Model class with data persistence
- **List Management**: Adding, deleting, and modifying list items
- **User Interface**: Checkboxes, text fields, and toolbar actions
- **Data Validation**: Input validation and empty state handling
- **Navigation**: NavigationStack with toolbar and safe area insets

## Author

Created by Ahmet Büyükçelik as part of Apple Developer Tutorials learning journey.

---

*Never forget your groceries again! 🛒✅*
