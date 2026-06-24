# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Building and Running

Open `Tip Calculator.xcodeproj` in Xcode and use Cmd+R to build and run on a simulator or device. There is no CLI build setup — all building is done through Xcode.

To build from the command line:
```bash
xcodebuild -project "Tip Calculator.xcodeproj" -scheme "Tip Calculator" -destination "platform=iOS Simulator,name=iPhone 16"
```

There are no tests in this project.

## Architecture

This is a minimal SwiftUI iOS app with two source files under `Tip Calculator/`:

- `Tip_CalculatorApp.swift` — app entry point, renders `ContentView` in a `WindowGroup`
- `ContentView.swift` — the entire UI and logic in a single `View`

All state lives in `ContentView` via `@State` properties (`billAmount`, `tipPercentage`). Computed properties (`tipAmount`, `totalAmount`) derive values from state. There are no models, view models, services, or other layers.

The tip percentage options are fixed at 15, 18, 20, and 25%, with 20% as the default. Currency formatting is hardcoded to USD.
