import Foundation

struct RecordingGoal: Equatable {
    var sport: Sport
    var sessionActivity: SessionActivity
    var moveCalories: Int
    var distanceMeters: Double
    var durationSeconds: Int
    var heartRate: Int
    var steps: Int
    var effortLevel: EffortLevel

    static let defaultRun = RecordingGoal(
        sport: .running,
        sessionActivity: .run,
        moveCalories: 477,
        distanceMeters: 5480,
        durationSeconds: 1178,
        heartRate: 106,
        steps: 11384,
        effortLevel: .medium
    )

    var moveDisplay: String {
        "\(moveCalories)cal"
    }

    var distanceDisplay: String {
        String(format: "%.2f km", distanceMeters / 1000)
    }

    func distanceDisplay(unit: DistanceUnit) -> String {
        unit.distanceDisplay(meters: distanceMeters)
    }

    var sessionMetricDistanceDisplay: String {
        sessionActivity.sessionMetricDistanceDisplay
    }

    var sessionMetricPaceDisplay: String {
        sessionActivity.sessionMetricPaceDisplay
    }

    var durationDisplay: String {
        WorkoutFormatters.duration(seconds: durationSeconds)
    }

    var averagePaceDisplay: String {
        guard distanceMeters > 0 else { return "--:--/km" }
        let secondsPerKilometer = Int((Double(durationSeconds) / (distanceMeters / 1000)).rounded())
        return "\(WorkoutFormatters.duration(seconds: secondsPerKilometer))/km"
    }

    func averagePaceDisplay(unit: DistanceUnit) -> String {
        let distance = unit.distance(meters: distanceMeters)
        guard distance > 0 else { return "--:--/\(unit.abbreviation)" }
        let secondsPerUnit = Int((Double(durationSeconds) / distance).rounded())
        return "\(WorkoutFormatters.duration(seconds: secondsPerUnit))/\(unit.abbreviation)"
    }

    var heartRateDisplay: String {
        "\(heartRate)bpm"
    }

    var stepsDisplay: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = "."
        return formatter.string(from: NSNumber(value: steps)) ?? "\(steps)"
    }

    var activityDisplay: String {
        sessionActivity.title
    }

    mutating func selectActivity(_ activity: SessionActivity) {
        sessionActivity = activity
        sport = activity.sport
    }

    mutating func advanceSport() {
        switch sport {
        case .running:
            sport = .hiking
            sessionActivity = .hike
            moveCalories = 410
            distanceMeters = 4200
            durationSeconds = 2100
            heartRate = 101
            steps = 8200
        case .hiking:
            sport = .cycling
            sessionActivity = .ride
            moveCalories = 620
            distanceMeters = 18200
            durationSeconds = 2700
            heartRate = 118
            steps = 4200
        case .cycling:
            sport = .running
            sessionActivity = .run
            moveCalories = 477
            distanceMeters = 5480
            durationSeconds = 1178
            heartRate = 106
            steps = 11384
        }
    }
}

enum SessionActivityCategory: String, CaseIterable, Identifiable {
    case topSports = "Your Top Sports"
    case footSports = "Foot Sports"
    case cycleSports = "Cycling"
    case strength = "Strength"
    case racketSports = "Racket Sports"
    case waterSports = "Water Sports"
    case winterSports = "Winter Sports"
    case teamSports = "Team Sports"
    case otherSports = "Other Sports"

    var id: String { rawValue }

    var symbolName: String {
        switch self {
        case .topSports: "star.fill"
        case .footSports: "figure.run"
        case .cycleSports: "bicycle"
        case .strength: "dumbbell.fill"
        case .racketSports: "tennis.racket"
        case .waterSports: "sailboat.fill"
        case .winterSports: "snowflake"
        case .teamSports: "soccerball"
        case .otherSports: "square.grid.2x2.fill"
        }
    }

    var activities: [SessionActivity] {
        switch self {
        case .topSports:
            [.run]
        case .footSports:
            [.run, .trailRun, .walk, .hike]
        case .cycleSports:
            [.ride, .mountainBikeRide, .gravelRide, .eMountainBikeRide, .handcycle]
        case .strength:
            [.weightTraining, .workout, .hiit, .crossfit, .physicalTherapy]
        case .racketSports:
            [.tennis, .padel, .pickleball]
        case .waterSports:
            [.windsurfSession, .kitesurfSession, .kayak, .row, .canoe, .sail]
        case .winterSports:
            [.iceSkate, .alpineSki, .nordicSki, .backcountrySki, .snowboard, .snowshoe]
        case .teamSports:
            [.footballSoccer, .basketball, .volleyball, .cricket]
        case .otherSports:
            [.inlineSkate, .rollerSki, .rockClimb, .elliptical, .stairStepper, .yoga, .dance, .skateboard, .golf, .pilates]
        }
    }
}

enum SessionActivity: String, CaseIterable, Identifiable {
    case run
    case trailRun
    case walk
    case hike
    case wheelchair
    case ride
    case mountainBikeRide
    case gravelRide
    case eBikeRide
    case eMountainBikeRide
    case handcycle
    case velomobileRide
    case weightTraining
    case workout
    case hiit
    case crossfit
    case physicalTherapy
    case tennis
    case padel
    case pickleball
    case windsurfSession
    case kitesurfSession
    case kayak
    case row
    case canoe
    case sail
    case iceSkate
    case alpineSki
    case nordicSki
    case backcountrySki
    case snowboard
    case snowshoe
    case footballSoccer
    case basketball
    case volleyball
    case cricket
    case inlineSkate
    case rollerSki
    case rockClimb
    case elliptical
    case stairStepper
    case yoga
    case dance
    case skateboard
    case golf
    case pilates

    var id: String { rawValue }

    var title: String {
        switch self {
        case .run: "Run"
        case .trailRun: "Trail Run"
        case .walk: "Walk"
        case .hike: "Hike"
        case .wheelchair: "Wheelchair"
        case .ride: "Ride"
        case .mountainBikeRide: "Mountain Bike Ride"
        case .gravelRide: "Gravel Ride"
        case .eBikeRide: "E-Bike Ride"
        case .eMountainBikeRide: "E-Mountain Bike Ride"
        case .handcycle: "Handcycle"
        case .velomobileRide: "Velomobile Ride"
        case .weightTraining: "Weight Training"
        case .workout: "Workout"
        case .hiit: "HIIT"
        case .crossfit: "Crossfit"
        case .physicalTherapy: "Physical Therapy"
        case .tennis: "Tennis"
        case .padel: "Racket Ball"
        case .pickleball: "Pickleball"
        case .windsurfSession: "Windsurf Session"
        case .kitesurfSession: "Kitesurf Session"
        case .kayak: "Kayak"
        case .row: "Row"
        case .canoe: "Canoe"
        case .sail: "Sail"
        case .iceSkate: "Ice Skate"
        case .alpineSki: "Alpine Ski"
        case .nordicSki: "Nordic Ski"
        case .backcountrySki: "Backcountry Ski"
        case .snowboard: "Snowboard"
        case .snowshoe: "Snowshoe"
        case .footballSoccer: "Football (Soccer)"
        case .basketball: "Basketball"
        case .volleyball: "Volleyball"
        case .cricket: "Cricket"
        case .inlineSkate: "Inline Skate"
        case .rollerSki: "Roller Ski"
        case .rockClimb: "Rock Climb"
        case .elliptical: "Elliptical"
        case .stairStepper: "Stair Stepper"
        case .yoga: "Yoga"
        case .dance: "Dance"
        case .skateboard: "Skateboard"
        case .golf: "Golf"
        case .pilates: "Pilates"
        }
    }

    var symbolName: String {
        switch self {
        case .run, .trailRun: "figure.run"
        case .walk: "figure.walk"
        case .hike: "figure.hiking"
        case .wheelchair: "figure.roll"
        case .ride, .mountainBikeRide, .gravelRide, .eBikeRide, .eMountainBikeRide, .handcycle, .velomobileRide: "bicycle"
        case .weightTraining: "dumbbell.fill"
        case .workout, .hiit, .crossfit: "waveform.path.ecg"
        case .physicalTherapy: "figure.cooldown"
        case .tennis, .padel, .pickleball: "tennis.racket"
        case .windsurfSession, .kitesurfSession, .sail: "sailboat.fill"
        case .kayak, .row, .canoe: "figure.rower"
        case .iceSkate, .alpineSki, .nordicSki, .backcountrySki, .snowboard, .snowshoe, .rollerSki: "snowflake"
        case .footballSoccer: "soccerball"
        case .basketball: "basketball.fill"
        case .volleyball: "volleyball.fill"
        case .cricket: "figure.cricket"
        case .inlineSkate: "figure.skating"
        case .rockClimb: "figure.climbing"
        case .elliptical, .stairStepper: "figure.step.training"
        case .yoga: "figure.yoga"
        case .dance: "figure.dance"
        case .skateboard: "figure.skateboarding"
        case .golf: "figure.golf"
        case .pilates: "figure.pilates"
        }
    }

    var sport: Sport {
        switch self {
        case .ride, .mountainBikeRide, .gravelRide, .eBikeRide, .eMountainBikeRide, .handcycle, .velomobileRide:
            .cycling
        case .hike, .walk, .trailRun, .snowshoe, .rockClimb:
            .hiking
        default:
            .running
        }
    }

    var sessionMetricDistanceDisplay: String {
        switch sessionDistanceUnit {
        case "FT": "0FT"
        default: "0.00\(sessionDistanceUnit)"
        }
    }

    var sessionMetricPaceDisplay: String {
        switch sessionDistanceUnit {
        case "FT": "--FT"
        default: "--:--/\(sessionDistanceUnit)"
        }
    }

    private var sessionDistanceUnit: String {
        switch self {
        case .rockClimb, .stairStepper, .elliptical, .weightTraining, .workout, .hiit, .crossfit, .physicalTherapy, .yoga, .dance, .pilates:
            "FT"
        case .kayak, .row, .canoe, .sail, .windsurfSession, .kitesurfSession, .iceSkate, .alpineSki, .nordicSki, .backcountrySki, .snowboard, .snowshoe, .inlineSkate, .rollerSki:
            "KM"
        default:
            "MI"
        }
    }
}

enum EffortLevel: String, CaseIterable, Identifiable {
    case low = "L"
    case medium = "M"
    case high = "H"

    var id: String { rawValue }
}
