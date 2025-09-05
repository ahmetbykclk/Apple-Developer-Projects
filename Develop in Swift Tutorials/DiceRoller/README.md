# DiceRoller - Interactive Dice Game

A SwiftUI application that simulates rolling dice with customizable sides and quantities. Features beautiful animations, multiple dice types, and an intuitive interface for tabletop gaming enthusiasts.

## Screenshots

<img src="./Screenshot.png" width="300" alt="Dice Roller App">

## Features

- **Multiple Dice Types**: 4, 6, 8, 12, and 20-sided dice options
- **Dynamic Dice Count**: Add or remove dice (1-5 dice at once)
- **Animated Rolling**: Smooth animations when rolling dice
- **SF Symbols Integration**: Beautiful 6-sided die faces using system icons
- **Custom Dice Design**: Rounded rectangles for non-6-sided dice
- **Interactive Interface**: Tap dice to roll, segmented picker for dice types
- **Gaming Ready**: Perfect for tabletop RPGs and board games

## How It Works

1. **Select Dice Type**: Choose from 4, 6, 8, 12, or 20-sided dice
2. **Add/Remove Dice**: Use + and - buttons to control dice count
3. **Roll Dice**: Tap any dice to roll it with animation
4. **View Results**: See the rolled values with visual dice representations
5. **Multiple Rolls**: Each dice can be rolled independently

## Technical Details

- **Platform**: iOS 15.0+
- **Language**: Swift
- **Framework**: SwiftUI
- **Architecture**: MVVM with @State and @Binding
- **Key Concepts**: Custom views, animations, segmented picker, ScrollView
- **Target**: iPhone (Portrait orientation)

## Setup Instructions

1. Open `DiceRoller.xcodeproj` in Xcode
2. Select your target device or simulator
3. Build and run the project (⌘+R)
4. Start rolling dice!

## Requirements

- Xcode 13.0 or later
- iOS 15.0 or later
- Swift 5.5 or later

## About

This project is part of Apple's "Develop in Swift Tutorials" series. It demonstrates:

- **Custom Components**: Building reusable DiceView components
- **State Management**: @State and @Binding for data flow
- **Animations**: withAnimation for smooth user interactions
- **SF Symbols**: Using system icons for 6-sided dice
- **User Interface**: Segmented picker, ScrollView, and button interactions

## Author

Created by Ahmet Büyükçelik as part of Apple Developer Tutorials learning journey.

---

*Roll the dice and let fate decide! 🎲🎮*
