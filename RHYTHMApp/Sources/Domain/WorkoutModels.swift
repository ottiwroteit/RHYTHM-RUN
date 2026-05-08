import Foundation

enum DistanceUnit {
    case metric
    case imperial
    case feet

    var abbreviation: String {
        switch self {
        case .metric: "km"
        case .imperial: "mi"
        case .feet: "ft"
        }
    }

    var toggleTitle: String {
        switch self {
        case .metric: "KM"
        case .imperial: "MI"
        case .feet: "FT"
        }
    }

    var next: DistanceUnit {
        switch self {
        case .imperial: .metric
        case .metric: .feet
        case .feet: .imperial
        }
    }

    func distance(meters: Double) -> Double {
        switch self {
        case .metric:
            meters / 1000
        case .imperial:
            meters / 1609.344
        case .feet:
            meters * 3.28084
        }
    }

    func distanceDisplay(meters: Double) -> String {
        let value = distance(meters: meters)
        switch self {
        case .feet:
            return "\(Int(value.rounded())) \(abbreviation)"
        default:
            return String(format: "%.2f %@", value, abbreviation)
        }
    }
}

enum Sport: String, CaseIterable, Identifiable {
    case running
    case hiking
    case cycling

    var id: String { rawValue }

    var title: String {
        switch self {
        case .running: "Running"
        case .hiking: "Hiking"
        case .cycling: "Cycling"
        }
    }

    var actionTitle: String {
        switch self {
        case .running: "Run"
        case .hiking: "Hike"
        case .cycling: "Ride"
        }
    }

    var symbolName: String {
        switch self {
        case .running: "figure.run"
        case .hiking: "figure.hiking"
        case .cycling: "figure.outdoor.cycle"
        }
    }
}

struct RoutePoint: Hashable {
    let x: Double
    let y: Double
}

struct ZoneValue: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let value: Double
    let detail: String
}

struct Split: Identifiable, Hashable {
    let id = UUID()
    let label: String
    let pace: String
    let heartRate: Int
}

struct Workout: Identifiable, Hashable {
    let id: UUID
    let sport: Sport
    let title: String
    let dateLabel: String
    let location: String
    let distanceMeters: Double
    let durationSeconds: Int
    let avgPaceSecondsPerKilometer: Int
    let calories: Int
    let heartRate: Int
    let elevationMeters: Int
    let cadence: Int
    let effortScore: Int
    let route: [RoutePoint]
    let heartRateSeries: [Double]
    let paceZones: [ZoneValue]
    let splits: [Split]

    static func sample(
        _ sport: Sport,
        distanceMeters: Double,
        calories: Int,
        title: String? = nil
    ) -> Workout {
        Workout(
            id: UUID(),
            sport: sport,
            title: title ?? sport.title,
            dateLabel: "Today",
            location: "Austin, TX",
            distanceMeters: distanceMeters,
            durationSeconds: 2400,
            avgPaceSecondsPerKilometer: 330,
            calories: calories,
            heartRate: 132,
            elevationMeters: 42,
            cadence: 168,
            effortScore: 72,
            route: SampleRoutes.loop,
            heartRateSeries: [0.32, 0.44, 0.38, 0.58, 0.49, 0.64, 0.61, 0.72],
            paceZones: [
                ZoneValue(name: "Z2", value: 0.22, detail: "easy"),
                ZoneValue(name: "Z3", value: 0.56, detail: "tempo"),
                ZoneValue(name: "Z4", value: 0.21, detail: "threshold")
            ],
            splits: [
                Split(label: "1K", pace: "5:30", heartRate: 126),
                Split(label: "2K", pace: "5:18", heartRate: 134),
                Split(label: "3K", pace: "5:11", heartRate: 141)
            ]
        )
    }
}

enum SampleRoutes {
    static let loop: [RoutePoint] = [
        RoutePoint(x: 0.18, y: 0.82),
        RoutePoint(x: 0.26, y: 0.64),
        RoutePoint(x: 0.42, y: 0.52),
        RoutePoint(x: 0.38, y: 0.34),
        RoutePoint(x: 0.60, y: 0.28),
        RoutePoint(x: 0.72, y: 0.42),
        RoutePoint(x: 0.66, y: 0.62),
        RoutePoint(x: 0.82, y: 0.76)
    ]
}
