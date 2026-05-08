import SwiftUI

struct WorkoutDetailView: View {
    let workout: Workout

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 22) {
                hero
                statsGrid
                intelligenceCard
                routeAndSplits
                zones
            }
            .padding(16)
            .padding(.bottom, 28)
        }
        .background(RhythmTheme.background.ignoresSafeArea())
        .navigationTitle(workout.sport.actionTitle)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(workout.title)
                        .font(.title2.weight(.black))
                    Text("\(workout.dateLabel) - \(workout.location)")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(RhythmTheme.secondaryText)
                }
                Spacer()
                Image(systemName: "bookmark")
                    .font(.title3.weight(.bold))
            }

            RouteMapCard(route: workout.route, accent: workout.sport.accent)
                .frame(height: 220)

            HStack {
                MetricBlock(label: "Distance", value: WorkoutFormatters.distance(workout.distanceMeters, unit: .metric))
                MetricBlock(label: "Pace", value: WorkoutFormatters.pace(secondsPerKilometer: workout.avgPaceSecondsPerKilometer))
                MetricBlock(label: "Time", value: WorkoutFormatters.duration(seconds: workout.durationSeconds))
            }
        }
        .foregroundStyle(.white)
        .rhythmCard()
    }

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            StatTile(title: "Calories", value: "\(workout.calories)", unit: "Cal", color: RhythmTheme.orange)
            StatTile(title: "Avg Heart", value: "\(workout.heartRate)", unit: "bpm", color: RhythmTheme.mint)
            StatTile(title: "Elevation", value: "\(workout.elevationMeters)", unit: "m", color: RhythmTheme.slate)
            StatTile(title: "Effort", value: "\(workout.effortScore)", unit: "score", color: RhythmTheme.yellow)
        }
    }

    private var intelligenceCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Image(systemName: "sparkles")
                    .foregroundStyle(RhythmTheme.orange)
                Text("ATHLETE INTELLIGENCE")
                    .font(.caption.weight(.black))
                    .tracking(2)
            }

            Text("You held a steady rhythm with a controlled finish. The middle section shows the strongest aerobic block, while cadence stayed compact enough for a clean next-session progression.")
                .font(.body.weight(.semibold))
                .lineSpacing(4)

            Button("Got it") {}
                .font(.headline.weight(.black))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(RhythmTheme.orange, in: Capsule())
        }
        .foregroundStyle(.white)
        .rhythmCard()
    }

    private var routeAndSplits: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitle(title: "Results", action: "\(workout.splits.count) splits")

            ForEach(workout.splits) { split in
                HStack {
                    Text(split.label)
                        .font(.headline.weight(.black))
                        .frame(width: 58, alignment: .leading)
                    VStack(alignment: .leading) {
                        Text(split.pace)
                            .font(.body.weight(.bold))
                        Text("\(split.heartRate) bpm")
                            .font(.caption)
                            .foregroundStyle(RhythmTheme.secondaryText)
                    }
                    Spacer()
                    Image(systemName: "medal")
                        .foregroundStyle(workout.sport.accent)
                }
                .foregroundStyle(.white)
                .padding(.vertical, 9)
                .overlay(alignment: .bottom) {
                    Rectangle().fill(RhythmTheme.line).frame(height: 1)
                }
            }
        }
        .rhythmCard()
    }

    private var zones: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionTitle(title: "Pace Zones")

            ForEach(workout.paceZones) { zone in
                HStack(spacing: 12) {
                    Text(zone.name)
                        .font(.caption.weight(.black))
                        .frame(width: 38, alignment: .leading)
                    GeometryReader { proxy in
                        ZStack(alignment: .leading) {
                            Capsule().fill(.white.opacity(0.10))
                            Capsule()
                                .fill(workout.sport.accent)
                                .frame(width: max(8, proxy.size.width * zone.value))
                        }
                    }
                    .frame(height: 12)
                    Text("\(Int(zone.value * 100))%")
                        .font(.caption.weight(.bold))
                        .frame(width: 42, alignment: .trailing)
                }
                .foregroundStyle(.white)
            }
        }
        .rhythmCard()
    }
}

private struct StatTile: View {
    let title: String
    let value: String
    let unit: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title.uppercased())
                .font(.caption2.weight(.black))
                .foregroundStyle(RhythmTheme.secondaryText)
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(value)
                    .font(.title.weight(.black))
                    .monospacedDigit()
                Text(unit)
                    .font(.caption.weight(.black))
                    .foregroundStyle(color)
            }
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .rhythmCard()
    }
}

