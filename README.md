# Tip Calculator

A minimal iOS tip calculator built with SwiftUI.

## Features

- Enter a bill amount with a USD currency keyboard
- Choose a tip percentage: 15%, 18%, 20%, or 25% (default: 20%)
- See the calculated tip amount and total bill in real time

## Requirements

- Xcode 15+
- iOS 17+ deployment target

## Getting Started

Open `Tip Calculator.xcodeproj` in Xcode and press **Cmd+R** to build and run on a simulator or device.

To build from the command line:

```bash
xcodebuild -project "Tip Calculator.xcodeproj" -scheme "Tip Calculator" -destination "platform=iOS Simulator,name=iPhone 16"
```

## Project Structure

```
Tip Calculator/
├── Tip_CalculatorApp.swift   # App entry point
└── ContentView.swift         # All UI and logic
```

All state is managed with `@State` properties directly in `ContentView`. There are no models, view models, or additional layers.
