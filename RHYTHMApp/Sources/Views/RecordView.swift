import SwiftUI

struct RecordView: View {
    @State private var goal = RecordingGoal.defaultRun
    @State private var isGoalSet = false

    var body: some View {
        if isGoalSet {
            LiveRecordView(goal: $goal)
        } else {
            GoalSummaryView(goal: $goal) {
                isGoalSet = true
            }
        }
    }
}

private struct LiveRecordView: View {
    @Binding var goal: RecordingGoal
    @State private var isTracking = false

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 18) {
                RhythmHeader(title: "Session", trailing: "LIVE")
                sportPicker
                liveMetrics
                RouteMapCard(route: SampleRoutes.loop, accent: sport.accent)
                    .frame(height: 260)
                controls
            }
            .padding(16)
            .padding(.bottom, 28)
        }
        .background(RhythmTheme.background.ignoresSafeArea())
    }

    private var sport: Sport {
        goal.sport
    }

    private var sportPicker: some View {
        HStack(spacing: 8) {
            ForEach(Sport.allCases) { option in
                IconOptionButton(
                    symbol: option.symbolName,
                    title: option.title,
                    isSelected: sport == option,
                    selectedForeground: .black,
                    selectedBackground: option.accent,
                    foreground: .white,
                    background: RhythmTheme.panelRaised
                ) {
                    goal.sport = option
                }
            }
        }
    }

    private var liveMetrics: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Text("MOVE")
                    .font(.caption.weight(.black))
                    .tracking(3)
                Spacer()
            Text(isTracking ? "In Session" : "Ready")
                    .font(.caption.weight(.black))
                    .foregroundStyle(sport.accent)
            }

            Text(goal.activityDisplay.uppercased())
                .font(.caption.weight(.black))
                .tracking(2.4)
                .foregroundStyle(sport.accent)

            Text(isTracking ? "0:04" : "0:00")
                .font(.system(size: 78, weight: .light, design: .rounded))
                .monospacedDigit()

            HStack {
                MetricBlock(label: "Distance", value: isTracking ? "0.02KM" : "0M")
                MetricBlock(label: "Pace", value: isTracking ? "5:35/km" : "--")
                MetricBlock(label: "Pulse", value: isTracking ? "120BPM" : "--")
            }

            Sparkline(values: [0.22, 0.32, 0.28, 0.43, 0.39, 0.55, 0.51], color: .black, fill: sport.accent.opacity(0.85))
                .frame(height: 80)
        }
        .foregroundStyle(.white)
        .rhythmCard()
    }

    private var controls: some View {
        VStack(spacing: 12) {
            Button {
                isTracking.toggle()
            } label: {
                HStack {
                    Image(systemName: isTracking ? "pause.fill" : "play.fill")
                    Text(isTracking ? "Pause \(goal.sessionActivity.title)" : "Start \(goal.sessionActivity.title)")
                }
                .font(.headline.weight(.black))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .foregroundStyle(.black)
                .background(sport.accent, in: Capsule())
            }

            HStack(spacing: 12) {
                CircleButton(symbol: "location.fill")
                CircleButton(symbol: "music.note")
                CircleButton(symbol: "lock.fill")
                CircleButton(symbol: "gearshape.fill")
            }
        }
    }
}

private struct GoalSummaryView: View {
    @Binding var goal: RecordingGoal
    @State private var isShowingRunOptions = false
    @State private var distanceUnit: DistanceUnit = .imperial
    let onBeginRecord: () -> Void

    var body: some View {
        ZStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    RhythmHeader(title: "Summary")
                        .foregroundStyle(.black)

                    VStack(alignment: .leading, spacing: 12) {
                        GoalAnalogDial(goal: goal, distanceUnit: distanceUnit) {
                            distanceUnit = distanceUnit.next
                        }
                            .frame(height: 488)

                        goalControls
                    }

                    Button(action: onBeginRecord) {
                        VStack(spacing: 7) {
                            if goal.sport == .running {
                                Text(goal.activityDisplay.uppercased())
                                    .font(.caption2.weight(.black))
                                    .tracking(1.5)
                                    .foregroundStyle(RhythmTheme.orange.opacity(0.72))
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.72)
                            }

                            HStack {
                                Image(systemName: "record.circle")
                                Text("BEGIN SESSION")
                            }
                            .font(.headline.weight(.black))
                            .tracking(1.5)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .foregroundStyle(RhythmTheme.orange)
                        .background(.black, in: Capsule())
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 16)
                .padding(.top, 14)
                .padding(.bottom, 150)
                .blur(radius: isShowingRunOptions ? 14 : 0)
                .scaleEffect(isShowingRunOptions ? 0.98 : 1)
            }

            if isShowingRunOptions {
                ActivityChooser(goal: $goal, onBeginSession: onBeginRecord) {
                    isShowingRunOptions = false
                }
                .transition(.opacity.combined(with: .move(edge: .bottom)))
            }
        }
        .background(RhythmTheme.orange.ignoresSafeArea())
        .foregroundStyle(.black)
        .animation(.spring(response: 0.36, dampingFraction: 0.86), value: isShowingRunOptions)
    }

    private var goalControls: some View {
        VStack(spacing: 12) {
            Button {
                isShowingRunOptions = true
            } label: {
                HStack(spacing: 14) {
                    Image(systemName: goal.sessionActivity.symbolName)
                        .font(.title2.weight(.black))
                        .frame(width: 36, height: 36)
                        .foregroundStyle(RhythmTheme.orange)
                        .background(.black, in: Circle())

                    VStack(alignment: .leading, spacing: 3) {
                        Text("ACTIVITY")
                            .font(.caption2.weight(.black))
                            .tracking(2)
                            .foregroundStyle(.black.opacity(0.52))
                        Text(goal.activityDisplay)
                            .font(.headline.weight(.black))
                            .lineLimit(1)
                            .minimumScaleFactor(0.74)
                    }

                    Spacer()

                    Image(systemName: "chevron.up")
                        .font(.headline.weight(.black))
                }
                .foregroundStyle(.black)
                .frame(maxWidth: .infinity)
                .frame(minHeight: 58)
                .padding(.horizontal, 14)
                .background(.black.opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
            }
            .buttonStyle(.plain)

        }
    }
}

private struct ActivityChooser: View {
    @Binding var goal: RecordingGoal
    let onBeginSession: () -> Void
    let onDismiss: () -> Void
    @State private var searchText = ""
    @State private var expandedCategory: SessionActivityCategory? = .footSports

    var body: some View {
        ZStack(alignment: .bottom) {
            Rectangle()
                .fill(.black.opacity(0.42))
                .ignoresSafeArea()
                .onTapGesture(perform: onDismiss)

            VStack(spacing: 0) {
                Spacer(minLength: 92)

                VStack(spacing: 0) {
                    Capsule()
                        .fill(.white.opacity(0.18))
                        .frame(width: 46, height: 5)
                        .padding(.top, 10)
                        .padding(.bottom, 14)

                    HStack {
                        Text("Choose a Sport")
                            .font(.headline.weight(.black))
                        Spacer()
                        Button(action: onDismiss) {
                            Image(systemName: "xmark")
                                .font(.subheadline.weight(.black))
                                .frame(width: 36, height: 36)
                        }
                        .buttonStyle(.plain)
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 18)

                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                            .font(.caption.weight(.black))
                        TextField("Search", text: $searchText)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                    }
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.white.opacity(0.7))
                    .padding(.horizontal, 12)
                    .frame(height: 36)
                    .background(.white.opacity(0.10), in: Capsule())
                    .padding(.horizontal, 18)
                    .padding(.top, 8)
                    .padding(.bottom, 12)

                    ScrollView(showsIndicators: false) {
                        LazyVStack(alignment: .leading, spacing: 10) {
                            ForEach(SessionActivityCategory.allCases) { category in
                                let activities = filteredActivities(in: category)
                                if !activities.isEmpty {
                                    ActivityCategoryDropdown(
                                        category: category,
                                        activities: activities,
                                        selectedActivity: goal.sessionActivity,
                                        isExpanded: expandedCategory == category,
                                        onToggle: {
                                            expandedCategory = expandedCategory == category ? nil : category
                                        },
                                        onSelect: { activity in
                                            goal.selectActivity(activity)
                                        }
                                    )
                                }
                            }
                        }
                        .padding(.horizontal, 18)
                        .padding(.bottom, 14)
                    }
                    .frame(maxHeight: 376)

                    Button(action: onBeginSession) {
                        HStack {
                            Image(systemName: "play.fill")
                            Text("BEGIN SESSION")
                        }
                        .font(.headline.weight(.black))
                        .tracking(1.2)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .foregroundStyle(.black)
                        .background(RhythmTheme.orange, in: Capsule())
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, 18)
                    .padding(.top, 12)
                    .padding(.bottom, 18)
                }
                .background(Color(hex: 0x17181D).opacity(0.98), in: RoundedRectangle(cornerRadius: 28, style: .continuous))
                .shadow(color: .black.opacity(0.28), radius: 20, y: -10)
                .padding(.horizontal, 8)
                .padding(.bottom, 8)
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Activity options")
    }

    private func filteredActivities(in category: SessionActivityCategory) -> [SessionActivity] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !query.isEmpty else { return category.activities }
        return category.activities.filter { $0.title.lowercased().contains(query) }
    }
}

private struct ActivityCategoryDropdown: View {
    let category: SessionActivityCategory
    let activities: [SessionActivity]
    let selectedActivity: SessionActivity
    let isExpanded: Bool
    let onToggle: () -> Void
    let onSelect: (SessionActivity) -> Void

    private var selectedInCategory: SessionActivity? {
        activities.first { $0 == selectedActivity }
    }

    var body: some View {
        VStack(spacing: 8) {
            Button(action: onToggle) {
                HStack(spacing: 12) {
                    Image(systemName: selectedInCategory?.symbolName ?? category.symbolName)
                        .font(.headline.weight(.black))
                        .frame(width: 24)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(category.rawValue)
                            .font(.subheadline.weight(.black))
                            .lineLimit(1)
                        if let selectedInCategory {
                            Text(selectedInCategory.title)
                                .font(.caption2.weight(.bold))
                                .foregroundStyle(.white.opacity(0.56))
                                .lineLimit(1)
                        }
                    }

                    Spacer(minLength: 8)

                    Image(systemName: "chevron.down")
                        .font(.caption.weight(.black))
                        .foregroundStyle(RhythmTheme.orange)
                        .rotationEffect(.degrees(isExpanded ? 180 : 0))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(minHeight: 52)
                .padding(.horizontal, 14)
                .background(Color(hex: 0x22242B), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(.plain)

            if isExpanded {
                LazyVGrid(columns: [
                    GridItem(.flexible(), spacing: 8),
                    GridItem(.flexible(), spacing: 8)
                ], spacing: 8) {
                    ForEach(activities) { activity in
                        ActivityChip(
                            activity: activity,
                            isSelected: activity == selectedActivity
                        ) {
                            onSelect(activity)
                        }
                    }
                }
                .transition(.opacity.combined(with: .scale(scale: 0.97, anchor: .top)))
            }
        }
        .animation(.spring(response: 0.28, dampingFraction: 0.9), value: isExpanded)
    }
}

private struct ActivityChip: View {
    let activity: SessionActivity
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: activity.symbolName)
                    .font(.caption.weight(.black))
                Text(activity.title)
                    .font(.caption.weight(.black))
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 42)
            .foregroundStyle(isSelected ? .black : .white.opacity(0.94))
            .background(isSelected ? RhythmTheme.orange : Color(hex: 0x161D28), in: Capsule())
        }
        .buttonStyle(.plain)
    }
}

private struct GoalAnalogDial: View {
    let goal: RecordingGoal
    let distanceUnit: DistanceUnit
    let onToggleUnit: () -> Void

    private var displayedDistance: Double {
        distanceUnit.distance(meters: goal.distanceMeters)
    }

    private var progressFraction: CGFloat {
        let fractionalProgress = displayedDistance - floor(displayedDistance)
        return CGFloat(max(fractionalProgress, 0.06))
    }

    private var markerStart: Int {
        max(1, Int(floor(displayedDistance)) - 3)
    }

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                Circle()
                    .fill(RhythmTheme.background)
                    .frame(width: proxy.size.width * 1.16, height: proxy.size.width * 1.16)
                    .offset(x: proxy.size.width * 0.24, y: proxy.size.height * 0.06)

                Circle()
                    .trim(from: 0.05, to: 0.05 + progressFraction * 0.72)
                    .stroke(
                        Color(hex: 0x42A869).opacity(0.58),
                        style: StrokeStyle(lineWidth: 38, lineCap: .round)
                    )
                    .frame(width: proxy.size.width * 1.02, height: proxy.size.width * 1.02)
                    .rotationEffect(.degrees(145))
                    .offset(x: proxy.size.width * 0.24, y: proxy.size.height * 0.06)

                tickRing(size: proxy.size, count: 92, radius: proxy.size.width * 0.50)
                    .offset(x: proxy.size.width * 0.24, y: proxy.size.height * 0.06)

                Circle()
                    .strokeBorder(.black.opacity(0.45), lineWidth: 2)
                    .background(Circle().fill(RhythmTheme.panel))
                    .frame(width: proxy.size.width * 0.50)
                    .overlay {
                        VStack(spacing: 8) {
                            Text("AVG PACE")
                                .font(.caption2.weight(.black))
                                .tracking(1.2)
                                .foregroundStyle(RhythmTheme.mutedText)
                            Text(goal.averagePaceDisplay(unit: distanceUnit))
                                .font(.system(size: 29, weight: .light, design: .rounded))
                                .monospacedDigit()
                                .lineLimit(1)
                                .minimumScaleFactor(0.72)

                            HStack(spacing: 7) {
                                wheelMetric(title: "DIST", value: goal.distanceDisplay(unit: distanceUnit))
                                wheelMetric(title: "TIME", value: goal.durationDisplay)
                            }
                        }
                        .foregroundStyle(.white)
                    }
                    .offset(x: proxy.size.width * 0.10, y: proxy.size.height * 0.08)

                effortBadge
                    .offset(x: -proxy.size.width * 0.34, y: proxy.size.height * 0.39)
            }
        }
        .clipped()
    }

    private func tickRing(size: CGSize, count: Int, radius: CGFloat) -> some View {
        ZStack {
            ForEach(0..<count, id: \.self) { tick in
                Rectangle()
                    .fill(tick.isMultiple(of: 6) ? RhythmTheme.orange : RhythmTheme.orange.opacity(0.34))
                    .frame(width: tick.isMultiple(of: 6) ? 2 : 1, height: tick.isMultiple(of: 6) ? 32 : 18)
                    .offset(y: -radius)
                    .rotationEffect(.degrees(Double(tick) * 360 / Double(count)))
            }

            ForEach(0..<8, id: \.self) { marker in
                let value = markerStart + marker
                distanceMarker(value)
                    .rotationEffect(.degrees(-Double(marker + 1) * 27 - 156))
                    .offset(y: -radius * 0.90)
                    .rotationEffect(.degrees(Double(marker + 1) * 27 + 156))
            }
        }
        .frame(width: radius * 2, height: radius * 2)
    }

    private func distanceMarker(_ marker: Int) -> some View {
        Text("\(marker)\(distanceUnit.abbreviation)")
            .font(.system(size: 9, weight: .black, design: .rounded))
            .monospacedDigit()
            .foregroundStyle(.white.opacity(0.82))
            .shadow(color: .black.opacity(0.5), radius: 3, y: 1)
    }

    private func wheelMetric(title: String, value: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.caption.weight(.black))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.68)
            Text(title)
                .font(.system(size: 8, weight: .black))
                .tracking(0.8)
                .foregroundStyle(.white.opacity(0.48))
        }
        .frame(width: 74)
        .padding(.vertical, 5)
        .background(RhythmTheme.background.opacity(0.62), in: Capsule())
    }

    private var effortBadge: some View {
        Button(action: onToggleUnit) {
            ZStack {
                Circle()
                    .fill(RhythmTheme.background)
                    .frame(width: 76, height: 76)
                Image(systemName: goal.sport.symbolName)
                    .font(.title2.weight(.black))
                    .foregroundStyle(RhythmTheme.orange)
                    .offset(y: -5)
                Text(distanceUnit.toggleTitle)
                    .font(.system(size: 10, weight: .black, design: .rounded))
                    .foregroundStyle(.white.opacity(0.82))
                    .offset(y: 23)

                Path { path in
                    path.move(to: CGPoint(x: 52, y: 12))
                    path.addQuadCurve(to: CGPoint(x: 86, y: 38), control: CGPoint(x: 80, y: 12))
                    path.addQuadCurve(to: CGPoint(x: 52, y: 64), control: CGPoint(x: 80, y: 64))
                }
                .stroke(.black, lineWidth: 2)

            }
            .frame(width: 132, height: 98)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Change distance unit")
        .accessibilityValue(distanceUnit.toggleTitle)
    }
}

private struct GoalPill: View {
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 3) {
            Text(title)
                .font(.caption2.weight(.black))
                .foregroundStyle(.black.opacity(0.48))
            Text(value)
                .font(.headline.weight(.black))
                .lineLimit(1)
                .minimumScaleFactor(0.72)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 11)
        .background(.black.opacity(0.08), in: RoundedRectangle(cornerRadius: 8))
    }
}

private struct CircleButton: View {
    let symbol: String

    var body: some View {
        Button {} label: {
            Image(systemName: symbol)
                .font(.title3.weight(.bold))
                .frame(maxWidth: .infinity)
                .frame(height: 58)
                .foregroundStyle(.white)
                .background(RhythmTheme.panelRaised, in: RoundedRectangle(cornerRadius: 8))
        }
    }
}
