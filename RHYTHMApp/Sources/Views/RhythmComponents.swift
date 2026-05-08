import SwiftUI

struct RhythmHeader: View {
    let title: String
    var trailing: String = "APR. 9"

    var body: some View {
        HStack {
            Text("SUN")
                .font(.caption.weight(.bold))
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(.black.opacity(0.35), in: RoundedRectangle(cornerRadius: 4))

            Spacer()

            Text(title.uppercased())
                .font(.system(size: 18, weight: .bold, design: .monospaced))
                .tracking(6)

            Spacer()

            Text(trailing)
                .font(.caption.weight(.bold))
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(.black.opacity(0.35), in: RoundedRectangle(cornerRadius: 4))
        }
        .foregroundStyle(RhythmTheme.primaryText)
    }
}

struct SectionTitle: View {
    let title: String
    var action: String?

    var body: some View {
        HStack {
            Text(title.uppercased())
                .font(.system(size: 19, weight: .black, design: .monospaced))
                .tracking(5)
            Spacer()
            if let action {
                Text(action.uppercased())
                    .font(.caption.weight(.black))
                    .foregroundStyle(RhythmTheme.secondaryText)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 7)
                    .background(.black.opacity(0.45), in: RoundedRectangle(cornerRadius: 6))
                    .overlay(
                        RoundedRectangle(cornerRadius: 6)
                            .stroke(RhythmTheme.line, lineWidth: 1)
                    )
            }
        }
        .foregroundStyle(RhythmTheme.primaryText)
    }
}

struct MetricBlock: View {
    let label: String
    let value: String
    var color: Color = RhythmTheme.primaryText

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(label.uppercased())
                .font(.caption2.weight(.bold))
                .foregroundStyle(RhythmTheme.mutedText)
            Text(value)
                .font(.system(size: 20, weight: .black, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(color)
                .lineLimit(1)
                .minimumScaleFactor(0.72)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct IconOptionButton: View {
    let symbol: String
    let title: String?
    let isSelected: Bool
    var selectedForeground: Color = .black
    var selectedBackground: Color = RhythmTheme.orange
    var foreground: Color = RhythmTheme.primaryText
    var background: Color = RhythmTheme.panelRaised
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: symbol)
                    .font(.headline.weight(.black))
                if let title {
                    Text(title.uppercased())
                        .font(.caption2.weight(.black))
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 44)
            .padding(.vertical, title == nil ? 0 : 12)
            .foregroundStyle(isSelected ? selectedForeground : foreground)
            .background(isSelected ? selectedBackground : background, in: RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
    }
}

struct Sparkline: View {
    let values: [Double]
    var color: Color = .black
    var fill: Color = RhythmTheme.slate.opacity(0.85)

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                RoundedRectangle(cornerRadius: 4)
                    .fill(fill)

                ForEach(0..<4, id: \.self) { index in
                    Path { path in
                        let y = proxy.size.height * CGFloat(index + 1) / 5
                        path.move(to: CGPoint(x: 0, y: y))
                        path.addLine(to: CGPoint(x: proxy.size.width, y: y))
                    }
                    .stroke(.black.opacity(0.14), lineWidth: 1)
                }

                Path { path in
                    guard let first = values.first else { return }
                    path.move(to: point(for: first, index: 0, in: proxy.size))
                    for pair in Array(values.enumerated()).dropFirst() {
                        path.addLine(to: point(for: pair.element, index: pair.offset, in: proxy.size))
                    }
                }
                .stroke(color.opacity(0.78), style: StrokeStyle(lineWidth: 2, lineJoin: .round))
            }
        }
    }

    private func point(for value: Double, index: Int, in size: CGSize) -> CGPoint {
        let x = size.width * CGFloat(index) / CGFloat(max(values.count - 1, 1))
        let y = size.height - (size.height * CGFloat(value))
        return CGPoint(x: x, y: y)
    }
}

struct RouteMapCard: View {
    let route: [RoutePoint]
    var accent: Color = RhythmTheme.yellow

    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(hex: 0x63706E))

                mapGrid(size: proxy.size)
                    .stroke(.white.opacity(0.16), lineWidth: 1)

                Path { path in
                    guard let first = route.first else { return }
                    path.move(to: cgPoint(first, in: proxy.size))
                    for point in route.dropFirst() {
                        path.addLine(to: cgPoint(point, in: proxy.size))
                    }
                }
                .stroke(accent, style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))

                ForEach(route.prefix(2), id: \.self) { point in
                    Circle()
                        .fill(accent)
                        .frame(width: 14, height: 14)
                        .position(cgPoint(point, in: proxy.size))
                }

                HStack(spacing: 8) {
                    Image(systemName: "arrow.turn.up.right")
                    VStack(alignment: .leading, spacing: 0) {
                        Text("50mt")
                            .font(.title2.weight(.black))
                        Text("Bronner St.")
                            .font(.caption2.weight(.semibold))
                    }
                }
                .foregroundStyle(accent)
                .padding(10)
                .background(.black, in: RoundedRectangle(cornerRadius: 6))
                .padding(10)
            }
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
    }

    private func cgPoint(_ point: RoutePoint, in size: CGSize) -> CGPoint {
        CGPoint(x: CGFloat(point.x) * size.width, y: CGFloat(point.y) * size.height)
    }

    private func mapGrid(size: CGSize) -> Path {
        var path = Path()
        for index in 0...6 {
            let offset = CGFloat(index) * size.width / 6
            path.move(to: CGPoint(x: offset, y: 0))
            path.addLine(to: CGPoint(x: min(size.width, offset + 80), y: size.height))
        }
        for index in 0...6 {
            let y = CGFloat(index) * size.height / 6
            path.move(to: CGPoint(x: 0, y: y))
            path.addLine(to: CGPoint(x: size.width, y: max(0, y - 54)))
        }
        return path
    }
}

struct AnalogSummaryDial: View {
    let workout: Workout

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                Circle()
                    .fill(RhythmTheme.background)
                    .frame(width: proxy.size.width * 1.26, height: proxy.size.width * 1.26)
                    .offset(x: proxy.size.width * 0.32, y: proxy.size.height * 0.04)

                ForEach(0..<72, id: \.self) { tick in
                    Rectangle()
                        .fill(tick.isMultiple(of: 6) ? RhythmTheme.orange : RhythmTheme.orange.opacity(0.34))
                        .frame(width: tick.isMultiple(of: 6) ? 2 : 1, height: tick.isMultiple(of: 6) ? 34 : 20)
                        .offset(y: -proxy.size.width * 0.49)
                        .rotationEffect(.degrees(Double(tick) * 5))
                        .offset(x: proxy.size.width * 0.25, y: proxy.size.height * 0.08)
                }

                Circle()
                    .strokeBorder(RhythmTheme.line, lineWidth: 2)
                    .background(Circle().fill(RhythmTheme.panel))
                    .frame(width: proxy.size.width * 0.48)
                    .overlay {
                        VStack(spacing: 4) {
                            Text("STEPS")
                                .font(.caption2.weight(.black))
                                .foregroundStyle(RhythmTheme.mutedText)
                            Text("11.384")
                                .font(.system(size: 42, weight: .light, design: .rounded))
                                .monospacedDigit()
                            Text("\(workout.heartRate)bpm")
                                .font(.caption.weight(.black))
                                .padding(.horizontal, 18)
                                .padding(.vertical, 6)
                                .background(RhythmTheme.orange, in: Capsule())
                        }
                        .foregroundStyle(.white)
                    }
                    .offset(x: proxy.size.width * 0.24, y: proxy.size.height * 0.12)

                VStack(alignment: .leading, spacing: 16) {
                    Spacer()
                    Text(WorkoutFormatters.distance(5480, unit: .metric).lowercased())
                        .font(.title.weight(.bold))
                    HStack(spacing: 4) {
                        Text("L")
                        Text("M")
                        Text("H")
                    }
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(.black)
                    .padding(8)
                    .background(RhythmTheme.orange, in: Capsule())
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom, 18)
            }
        }
    }
}
