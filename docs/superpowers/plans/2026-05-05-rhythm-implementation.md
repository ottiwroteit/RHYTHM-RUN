# RHYTHM Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a runnable SwiftUI iOS app called RHYTHM with an Apple Watch UI target.

**Architecture:** Generate the Xcode project with XcodeGen, keep model/formatting logic in pure Swift files, compose iPhone screens from small SwiftUI components, and keep the watchOS UI target separate for reliable iteration.

**Tech Stack:** SwiftUI, MapKit, XCTest, XcodeGen, iOS Simulator, watchOS SwiftUI.

---

### Task 1: Project Skeleton

**Files:**
- Create: `project.yml`
- Create: `RHYTHMApp/Sources/RHYTHMApp.swift`
- Create: `RHYTHMWatch/Sources/RHYTHMWatchApp.swift`

- [x] Create deterministic XcodeGen configuration for iOS app, watchOS app, and iOS unit tests.
- [x] Add minimal SwiftUI app entry points.
- [x] Generate `RHYTHM.xcodeproj`.

### Task 2: Domain And Tests

**Files:**
- Create: `RHYTHMApp/Sources/Domain/WorkoutModels.swift`
- Create: `RHYTHMApp/Sources/Domain/SampleData.swift`
- Create: `RHYTHMApp/Sources/Domain/WorkoutFormatters.swift`
- Create: `RHYTHMTests/WorkoutFormattersTests.swift`

- [x] Write formatter and aggregate tests first.
- [x] Verify tests fail before implementation.
- [x] Add workout models, sample data, and formatters.
- [x] Verify tests pass.

### Task 3: iPhone UI

**Files:**
- Create: `RHYTHMApp/Sources/Design/RhythmTheme.swift`
- Create: `RHYTHMApp/Sources/Views/AppRootView.swift`
- Create: `RHYTHMApp/Sources/Views/DashboardView.swift`
- Create: `RHYTHMApp/Sources/Views/ActivityLogView.swift`
- Create: `RHYTHMApp/Sources/Views/WorkoutDetailView.swift`
- Create: `RHYTHMApp/Sources/Views/RecordView.swift`
- Create: `RHYTHMApp/Sources/Views/CommunityView.swift`
- Create: `RHYTHMApp/Sources/Views/RhythmComponents.swift`

- [x] Build tab shell and each main screen with static sample data.
- [x] Use black/orange visual language, compact typography, rings, charts, and route cards.
- [x] Keep controls tappable and readable on simulator-sized iPhones.

### Task 4: Apple Watch UI

**Files:**
- Create: `RHYTHMWatch/Sources/WatchLiveWorkoutView.swift`

- [x] Build simplified live workout UI matching the supplied watch sketch: speed, heart rate, effort/battery, next-up, map, and large start button.

### Task 5: Verification

**Files:**
- Modify as needed based on compiler/runtime errors.

- [x] Generate project.
- [x] Run unit tests.
- [x] Build iOS app for simulator.
- [x] Boot iPhone simulator if needed.
- [x] Install and launch RHYTHM locally.

