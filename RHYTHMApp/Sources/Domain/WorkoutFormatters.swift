import Foundation

enum WorkoutFormatters {
    static func distance(_ meters: Double, unit: DistanceUnit) -> String {
        switch unit {
        case .metric:
            if meters < 1000 {
                return "\(Int(meters.rounded()))M"
            }
            return String(format: "%.2fKM", meters / 1000)
        case .imperial:
            return String(format: "%.2fMI", meters / 1609.344)
        case .feet:
            return "\(Int((meters * 3.28084).rounded()))FT"
        }
    }

    static func duration(seconds: Int) -> String {
        let hours = seconds / 3600
        let minutes = (seconds % 3600) / 60
        let remainingSeconds = seconds % 60

        if hours > 0 {
            return "\(hours):\(String(format: "%02d", minutes)):\(String(format: "%02d", remainingSeconds))"
        }

        return "\(minutes):\(String(format: "%02d", remainingSeconds))"
    }

    static func pace(secondsPerKilometer: Int) -> String {
        "\(secondsPerKilometer / 60):\(String(format: "%02d", secondsPerKilometer % 60))/km"
    }

    static func moveCalories(for workouts: [Workout]) -> Int {
        workouts.reduce(0) { $0 + $1.calories }
    }
}
