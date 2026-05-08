# RHYTHM Design

RHYTHM is a native SwiftUI fitness app for runners, hikers, and cyclists. The first local build focuses on a polished static product shell inspired by the supplied mockup and recordings: bold black/orange activity dashboards, dense workout history, workout detail insights, route/map surfaces, and a simplified Apple Watch live workout UI.

## Scope

- iPhone app with Dashboard, Log, Record, and Community tabs.
- Dashboard with current move summary, ring-style progress, workout rows for hiking, cycling, and running, and weekly plan cards.
- Activity log with recent workouts, best-effort/result cards, route detail, pace zones, heart-rate zones, and insights.
- Record screen with sport picker, live metrics, map/route preview, and start controls.
- Community screen with run club cards and challenge tiles.
- Apple Watch target with simplified speed, heart rate, battery/effort, next-up, and route cards.

## Architecture

The project uses XcodeGen to generate `RHYTHM.xcodeproj`. Shared iPhone UI uses small SwiftUI views, static sample data, and pure formatter helpers covered by unit tests. The Watch app is its own SwiftUI watchOS target so the UI exists in the project and can be built separately.

## Non-Goals For First Simulator Run

- Live GPS recording.
- HealthKit permissions and workout persistence.
- Strava/Runna import APIs.
- Watch-to-phone sync.

