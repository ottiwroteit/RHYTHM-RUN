import XCTest
@testable import RHYTHM

final class WorkoutFormattersTests: XCTestCase {
    func testDistanceUsesMetersUnderOneKilometer() {
        XCTAssertEqual(WorkoutFormatters.distance(670, unit: .metric), "670M")
    }

    func testDistanceUsesKilometersAtAndAboveOneKilometer() {
        XCTAssertEqual(WorkoutFormatters.distance(1821, unit: .metric), "1.82KM")
    }

    func testDurationFormatsLargeDigitalTimer() {
        XCTAssertEqual(WorkoutFormatters.duration(seconds: 4918), "1:21:58")
    }

    func testMoveCaloriesSumAllPrimaryActivities() {
        let workouts = [
            Workout.sample(.running, distanceMeters: 1000, calories: 120),
            Workout.sample(.hiking, distanceMeters: 2000, calories: 240),
            Workout.sample(.cycling, distanceMeters: 3000, calories: 110)
        ]

        XCTAssertEqual(WorkoutFormatters.moveCalories(for: workouts), 470)
    }
}

