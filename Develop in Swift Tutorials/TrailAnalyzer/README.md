# TrailAnalyzer - Core ML Hiking Risk Predictor

TrailAnalyzer combines a SwiftUI data entry flow with a Core ML classifier to estimate the difficulty of an upcoming hike. Enter trail stats, submit the form, and instantly see a risk card plus a breakdown of all possible outcomes.

## Screenshots

<div style="display: flex; gap: 10px; flex-wrap: wrap;">
    <img src="./Screenshot1.png" width="300" alt="Trail Form">
    <img src="./Screenshot2.png" width="300" alt="Risk Prediction">
    <img src="./Screenshot3.png" width="300" alt="Risk Reference Cards">
</div>

## Features

- **Guided Intake Form**: Collects distance, elevation change, terrain, and wildlife risk
- **Custom Controls**: Uses segmented pickers, keyboard-ready text fields, and styled pickers
- **Core ML Integration**: Runs `TrailAnalyzerModel` locally to classify risk
- **Risk Cards**: Visual results with iconography, copy, and recommendation text
- **Reference Sheet**: Secondary screen listing every risk level for comparison
- **Trail Theme Modifier**: Shared background artwork that reinforces the hiking motif
- **Sample Prefill**: Automatically loads demo data for quick experimentation

## How It Works

1. **Enter Trail Data**: Provide distance (km), elevation gain (m), terrain type, and wildlife risk
2. **Submit**: Tap the CTA to instantiate `TrailAnalyzer` and run the Core ML model
3. **View Results**: A `RiskCard` communicates the predicted difficulty and guidance
4. **Compare Levels**: Use the info button to view the full list of risk explanations
5. **Iterate**: Adjust the inputs to see how the prediction changes

## Technical Details

- **Platform**: iOS 17.0+
- **Language**: Swift
- **Frameworks**: SwiftUI, Core ML
- **Architecture**: NavigationStack with modular form components
- **Key Concepts**: MLModel configuration, optional bindings, custom field components
- **Target**: iPhone (Portrait)

## Setup Instructions

1. Open `TrailAnalyzer.xcodeproj` in Xcode
2. Choose a simulator or device
3. Build and run (⌘+R)
4. Enter trail details and submit to see the predicted risk

## Requirements

- Xcode 15.0 or later
- iOS 17.0 or later
- Swift 5.9 or later

## About

Built as part of Apple's "Develop in Swift Tutorials" series to highlight:

- End-to-end Core ML integration in SwiftUI
- Form design, validation hints, and keyboard management
- Reusable view modifiers for consistent theming
- Information architecture with drill-down details

## Author

Created by Ahmet Büyükçelik as part of the Apple Developer Tutorials journey.

---

*Plan safer adventures with data-driven insights! 🥾📊*

