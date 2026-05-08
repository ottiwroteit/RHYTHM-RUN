import XCTest
@testable import RHYTHM

final class RecordingGoalTests: XCTestCase {
    func testDefaultGoalMatchesSummaryScreenMetrics() {
        let goal = RecordingGoal.defaultRun

        XCTAssertEqual(goal.moveDisplay, "477cal")
        XCTAssertEqual(goal.distanceDisplay, "5.48 km")
        XCTAssertEqual(goal.sessionMetricDistanceDisplay, "0.00MI")
        XCTAssertEqual(goal.sessionMetricPaceDisplay, "--:--/MI")
        XCTAssertEqual(goal.durationDisplay, "19:38")
        XCTAssertEqual(goal.averagePaceDisplay, "3:35/km")
        XCTAssertEqual(goal.distanceDisplay(unit: .imperial), "3.41 mi")
        XCTAssertEqual(goal.averagePaceDisplay(unit: .imperial), "5:46/mi")
        XCTAssertEqual(goal.heartRateDisplay, "106bpm")
        XCTAssertEqual(goal.activityDisplay, "Run")
    }

    func testSelectingActivityChangesActivityDisplayAndSport() {
        var goal = RecordingGoal.defaultRun

        goal.selectActivity(.trailRun)
        XCTAssertEqual(goal.activityDisplay, "Trail Run")
        XCTAssertEqual(goal.sport, .hiking)

        goal.selectActivity(.ride)
        XCTAssertEqual(goal.activityDisplay, "Ride")
        XCTAssertEqual(goal.sport, .cycling)
    }

    func testActivityCategoriesMatchChooserSections() {
        XCTAssertEqual(SessionActivityCategory.footSports.activities.map(\.title), ["Run", "Trail Run", "Walk", "Hike"])
        XCTAssertEqual(SessionActivityCategory.cycleSports.rawValue, "Cycling")
        XCTAssertTrue(SessionActivityCategory.cycleSports.activities.contains(.mountainBikeRide))
        XCTAssertFalse(SessionActivityCategory.cycleSports.activities.contains(.eBikeRide))
        XCTAssertFalse(SessionActivityCategory.cycleSports.activities.contains(.velomobileRide))
        XCTAssertTrue(SessionActivityCategory.racketSports.activities.map(\.title).contains("Racket Ball"))
        XCTAssertTrue(SessionActivityCategory.otherSports.activities.contains(.pilates))
    }

    func testGoalCanAdvanceThroughSportModesBeforeRecording() {
        var goal = RecordingGoal.defaultRun

        goal.advanceSport()
        XCTAssertEqual(goal.sport, .hiking)

        goal.advanceSport()
        XCTAssertEqual(goal.sport, .cycling)

        goal.advanceSport()
        XCTAssertEqual(goal.sport, .running)
    }
}
