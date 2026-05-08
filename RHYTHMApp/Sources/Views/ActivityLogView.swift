import SwiftUI

struct ActivityLogView: View {
    @State private var selectedWorkout = SampleData.featuredWorkout
    private let workouts = [SampleData.featuredWorkout] + SampleData.workouts

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    logHeader

                    ForEach(workouts) { workout in
                        NavigationLink {
                            WorkoutDetailView(workout: workout)
                        } label: {
                            LogCard(workout: workout)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 18)
                .padding(.bottom, 28)
            }
            .background(RhythmTheme.background.ignoresSafeArea())
            .navigationTitle("Activities")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }

    private var logHeader: some View {
        VStack(spacing: 14) {
            HStack {
                Circle()
                    .fill(.white)
                    .frame(width: 34, height: 34)
                    .overlay(Text("S").font(.caption.weight(.black)).foregroundStyle(.black))
                Spacer()
                Image(systemName: "plus")
                    .font(.title3.weight(.bold))
                Image(systemName: "calendar")
                    .font(.title3.weight(.bold))
            }

            HStack {
                Text("WORKOUTS")
                    .foregroundStyle(.white)
                Spacer()
                Text("PERFORMANCE")
                    .foregroundStyle(RhythmTheme.secondaryText)
            }
            .font(.subheadline.weight(.black))

            Rectangle()
                .fill(.white)
                .frame(height: 2)
        }
        .foregroundStyle(.white)
    }
}

private struct LogCard: View {
    let workout: Workout

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top) {
                Image(systemName: workout.sport.symbolName)
                    .font(.title3.weight(.black))
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 36)
                    .background(workout.sport.accent, in: RoundedRectangle(cornerRadius: 6))

                VStack(alignment: .leading, spacing: 4) {
                    Text(workout.title)
                        .font(.headline.weight(.black))
                        .foregroundStyle(.white)
                    Text("\(workout.dateLabel) - \(workout.location)")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(RhythmTheme.secondaryText)
                }

                Spacer()
            }

            HStack {
                MetricBlock(label: "Distance", value: WorkoutFormatters.distance(workout.distanceMeters, unit: .metric))
                MetricBlock(label: "Time", value: WorkoutFormatters.duration(seconds: workout.durationSeconds))
                MetricBlock(label: "Avg Pace", value: WorkoutFormatters.pace(secondsPerKilometer: workout.avgPaceSecondsPerKilometer))
            }

            HStack(spacing: 8) {
                ForEach(workout.splits.prefix(3)) { split in
                    Text(split.label)
                        .font(.caption2.weight(.black))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 6)
                        .background(.black.opacity(0.38), in: Capsule())
                }
            }
        }
        .rhythmCard()
        .overlay(alignment: .leading) {
            Rectangle()
                .fill(workout.sport.accent)
                .frame(width: 6)
                .clipShape(UnevenRoundedRectangle(topLeadingRadius: 8, bottomLeadingRadius: 8))
        }
    }
}

