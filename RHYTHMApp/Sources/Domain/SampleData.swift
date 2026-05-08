import Foundation

enum SampleData {
    static let workouts: [Workout] = [
        Workout(
            id: UUID(),
            sport: .hiking,
            title: "Barton Creek Climb",
            dateLabel: "Today",
            location: "Greenbelt Trail",
            distanceMeters: 980,
            durationSeconds: 2178,
            avgPaceSecondsPerKilometer: 720,
            calories: 186,
            heartRate: 112,
            elevationMeters: 118,
            cadence: 92,
            effortScore: 48,
            route: SampleRoutes.loop,
            heartRateSeries: [0.28, 0.34, 0.37, 0.43, 0.39, 0.48, 0.45, 0.52],
            paceZones: [
                ZoneValue(name: "Low", value: 0.62, detail: "steady"),
                ZoneValue(name: "Mid", value: 0.28, detail: "climb"),
                ZoneValue(name: "High", value: 0.10, detail: "push")
            ],
            splits: [
                Split(label: "0.3K", pace: "11:58", heartRate: 104),
                Split(label: "0.6K", pace: "12:14", heartRate: 116),
                Split(label: "0.9K", pace: "10:52", heartRate: 122)
            ]
        ),
        Workout(
            id: UUID(),
            sport: .cycling,
            title: "East Side Spin",
            dateLabel: "08.02",
            location: "Airport Boulevard",
            distanceMeters: 12300,
            durationSeconds: 1968,
            avgPaceSecondsPerKilometer: 160,
            calories: 312,
            heartRate: 128,
            elevationMeters: 65,
            cadence: 84,
            effortScore: 63,
            route: Array(SampleRoutes.loop.reversed()),
            heartRateSeries: [0.33, 0.45, 0.42, 0.57, 0.61, 0.58, 0.66, 0.72],
            paceZones: [
                ZoneValue(name: "Cruise", value: 0.42, detail: "smooth"),
                ZoneValue(name: "Tempo", value: 0.38, detail: "work"),
                ZoneValue(name: "Sprint", value: 0.20, detail: "fast")
            ],
            splits: [
                Split(label: "4K", pace: "2:41", heartRate: 118),
                Split(label: "8K", pace: "2:36", heartRate: 132),
                Split(label: "12K", pace: "2:29", heartRate: 145)
            ]
        ),
        Workout(
            id: UUID(),
            sport: .running,
            title: "Morning Ridge Run",
            dateLabel: "07.02",
            location: "Lady Bird Lake",
            distanceMeters: 670,
            durationSeconds: 491,
            avgPaceSecondsPerKilometer: 330,
            calories: 92,
            heartRate: 135,
            elevationMeters: 18,
            cadence: 172,
            effortScore: 74,
            route: SampleRoutes.loop,
            heartRateSeries: [0.38, 0.46, 0.41, 0.50, 0.56, 0.52, 0.61, 0.70],
            paceZones: [
                ZoneValue(name: "Z2", value: 0.22, detail: "easy"),
                ZoneValue(name: "Z3", value: 0.56, detail: "tempo"),
                ZoneValue(name: "Z4", value: 0.21, detail: "threshold")
            ],
            splits: [
                Split(label: "200M", pace: "1:04", heartRate: 122),
                Split(label: "400M", pace: "1:58", heartRate: 134),
                Split(label: "600M", pace: "1:49", heartRate: 141)
            ]
        )
    ]

    static let featuredWorkout = Workout(
        id: UUID(),
        sport: .running,
        title: "9mi Hilly Long Run",
        dateLabel: "Apr 24, 2026",
        location: "East Cesar Chavez",
        distanceMeters: 14484,
        durationSeconds: 5121,
        avgPaceSecondsPerKilometer: 352,
        calories: 913,
        heartRate: 150,
        elevationMeters: 90,
        cadence: 170,
        effortScore: 134,
        route: SampleRoutes.loop,
        heartRateSeries: [0.35, 0.52, 0.49, 0.72, 0.68, 0.82, 0.63, 0.91, 0.77, 0.88],
        paceZones: [
            ZoneValue(name: "Z1", value: 0.00, detail: "> 7:18"),
            ZoneValue(name: "Z2", value: 0.12, detail: "6:19-7:18"),
            ZoneValue(name: "Z3", value: 0.56, detail: "5:44-6:18"),
            ZoneValue(name: "Z4", value: 0.21, detail: "5:20-5:43"),
            ZoneValue(name: "Z5", value: 0.07, detail: "5:00-5:19")
        ],
        splits: [
            Split(label: "1K", pace: "5:30", heartRate: 132),
            Split(label: "1 Mile", pace: "9:51", heartRate: 140),
            Split(label: "5K", pace: "27:56", heartRate: 151),
            Split(label: "10K", pace: "57:30", heartRate: 160)
        ]
    )
}
