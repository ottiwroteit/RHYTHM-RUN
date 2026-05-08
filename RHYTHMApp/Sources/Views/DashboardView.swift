import SwiftUI

struct DashboardView: View {
    private let workouts = SampleData.workouts
    private let moveSeconds = 4918

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 22) {
                    RhythmHeader(title: "Activity")

                    currentMoveCard

                    VStack(spacing: 14) {
                        SectionTitle(title: "Workouts", action: "Show More")
                        ForEach(workouts) { workout in
                            NavigationLink {
                                WorkoutDetailView(workout: workout)
                            } label: {
                                WorkoutRow(workout: workout)
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    planStrip
                }
                .padding(.horizontal, 18)
                .padding(.top, 14)
                .padding(.bottom, 28)
            }
            .background(RhythmTheme.background.ignoresSafeArea())
        }
    }

    private var currentMoveCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .firstTextBaseline) {
                Text("MOVE")
                    .font(.system(size: 20, weight: .black, design: .monospaced))
                    .tracking(4)
                Spacer()
                Text("Now")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.black.opacity(0.38))
            }

            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text("13:38")
                    .font(.system(size: 74, weight: .light, design: .rounded))
                    .monospacedDigit()
                Text("48")
                    .font(.system(size: 25, weight: .medium, design: .rounded))
                    .monospacedDigit()
                    .baselineOffset(18)
            }

            HStack(spacing: 12) {
                MetricBlock(label: "Move", value: "\(WorkoutFormatters.moveCalories(for: workouts))CAL", color: .black)
                MetricBlock(label: "Distance", value: WorkoutFormatters.distance(1821, unit: .metric), color: .black)
                MetricBlock(label: "Pulse", value: "135BPM", color: .black)
            }

            Sparkline(values: SampleData.featuredWorkout.heartRateSeries, color: .black, fill: RhythmTheme.slate.opacity(0.85))
                .frame(height: 92)
                .overlay(alignment: .topTrailing) {
                    Text("111BPM")
                        .font(.caption2.weight(.black))
                        .foregroundStyle(.black.opacity(0.66))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(.black.opacity(0.10), in: Capsule())
                        .padding(8)
                }
        }
        .foregroundStyle(.black)
        .padding(16)
        .background(RhythmTheme.orange, in: RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(.black.opacity(0.20), lineWidth: 1)
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Current move \(WorkoutFormatters.duration(seconds: moveSeconds))")
    }

    private var planStrip: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitle(title: "Week Plan", action: "3 Ready")

            HStack(spacing: 12) {
                PlanTile(title: "Easy Run", subtitle: "40-45m", color: RhythmTheme.mint, symbol: "figure.run")
                PlanTile(title: "Trail Hike", subtitle: "Sat 8am", color: RhythmTheme.slate, symbol: "figure.hiking")
            }
        }
    }
}

private struct WorkoutRow: View {
    let workout: Workout

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .stroke(workout.sport.accent.opacity(0.18), lineWidth: 8)
                    .frame(width: 70, height: 70)
                Circle()
                    .fill(RhythmTheme.panelRaised)
                    .frame(width: 54, height: 54)
                Image(systemName: workout.sport.symbolName)
                    .font(.title2.weight(.black))
                    .foregroundStyle(workout.sport.accent)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(workout.sport.title.uppercased())
                    .font(.caption.weight(.black))
                    .foregroundStyle(RhythmTheme.secondaryText)
                Text(rowDistance(for: workout.distanceMeters))
                    .font(.system(size: 29, weight: .black, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)
            }
            .frame(minWidth: 106, maxWidth: .infinity, alignment: .leading)

            Spacer(minLength: 8)

            Sparkline(values: workout.heartRateSeries, color: .black, fill: RhythmTheme.slate.opacity(0.90))
                .frame(width: 104, height: 56)
                .overlay(alignment: .topLeading) {
                    Text(workout.dateLabel)
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(.black.opacity(0.7))
                        .padding(5)
                }
        }
        .padding(8)
        .background(.black.opacity(0.42), in: RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(RhythmTheme.line, lineWidth: 1)
        )
    }

    private func rowDistance(for meters: Double) -> String {
        if meters < 1000 {
            return "\(Int(meters.rounded()))M"
        }
        return String(format: "%.1fKM", meters / 1000)
    }
}

private struct PlanTile: View {
    let title: String
    let subtitle: String
    let color: Color
    let symbol: String

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Image(systemName: symbol)
                .font(.title2.weight(.black))
            Spacer()
            Text(title.uppercased())
                .font(.caption.weight(.black))
            Text(subtitle)
                .font(.title3.weight(.bold))
        }
        .foregroundStyle(.black)
        .frame(maxWidth: .infinity, minHeight: 128, alignment: .leading)
        .padding(14)
        .background(color, in: RoundedRectangle(cornerRadius: 8))
    }
}
