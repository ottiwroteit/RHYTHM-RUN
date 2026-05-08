import SwiftUI

struct WatchLiveWorkoutView: View {
    @State private var isLive = false

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 8) {
                speedCard
                modeStrip
                heartCard
                batteryCard
                nextCard
                routeCard
                startButton
            }
            .padding(.horizontal, 6)
            .padding(.vertical, 8)
        }
        .background(.black)
    }

    private var speedCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("SPEED")
                    .foregroundStyle(.yellow)
                Spacer()
                Text("KM/H")
                    .foregroundStyle(.yellow)
                Text("MPH")
                    .foregroundStyle(.gray)
            }
            .font(.system(size: 13, weight: .bold))

            Text(isLive ? "6.82" : "0.00")
                .font(.system(size: 52, weight: .light, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(.yellow)
                .minimumScaleFactor(0.8)
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.black, in: RoundedRectangle(cornerRadius: 10))
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(.white.opacity(0.38), lineWidth: 1))
    }

    private var modeStrip: some View {
        HStack(spacing: 0) {
            Text("ECO")
                .foregroundStyle(.black)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(.yellow)
            Text("NORMAL")
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(.white.opacity(0.22))
            Text("TURBO")
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(.white.opacity(0.14))
        }
        .font(.system(size: 12, weight: .black))
        .clipShape(RoundedRectangle(cornerRadius: 9))
    }

    private var heartCard: some View {
        HStack {
            Image(systemName: "heart.fill")
                .font(.title3)
            Text(isLive ? "120 BPM" : "-- BPM")
                .font(.system(size: 26, weight: .medium, design: .rounded))
                .monospacedDigit()
            Spacer()
            Image(systemName: "ellipsis")
        }
        .foregroundStyle(.black)
        .padding(10)
        .background(.white, in: RoundedRectangle(cornerRadius: 9))
    }

    private var batteryCard: some View {
        HStack {
            Image(systemName: "battery.75percent")
            Text("63%")
            Spacer()
        }
        .font(.system(size: 26, weight: .bold, design: .rounded))
        .foregroundStyle(.black)
        .padding(10)
        .background(.yellow, in: RoundedRectangle(cornerRadius: 9))
    }

    private var nextCard: some View {
        HStack {
            Image(systemName: "location.north.fill")
                .font(.title2)
            VStack(alignment: .leading, spacing: 0) {
                Text("NEXT UP")
                    .font(.system(size: 14, weight: .black))
                Text("Arcola Street")
                    .font(.system(size: 16, weight: .medium))
            }
            Spacer()
            Image(systemName: "ellipsis")
        }
        .foregroundStyle(.black)
        .padding(10)
        .background(.white, in: RoundedRectangle(cornerRadius: 9))
    }

    private var routeCard: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 9)
                .fill(Color(red: 0.38, green: 0.44, blue: 0.42))
            WatchGrid()
                .stroke(.white.opacity(0.18), lineWidth: 1)
            Path { path in
                path.move(to: CGPoint(x: 24, y: 94))
                path.addLine(to: CGPoint(x: 64, y: 70))
                path.addLine(to: CGPoint(x: 54, y: 40))
                path.addLine(to: CGPoint(x: 116, y: 24))
                path.addLine(to: CGPoint(x: 148, y: 52))
            }
            .stroke(.yellow, style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))

            Text("50mt")
                .font(.system(size: 18, weight: .black, design: .rounded))
                .foregroundStyle(.yellow)
                .padding(.horizontal, 9)
                .padding(.vertical, 5)
                .background(.black, in: RoundedRectangle(cornerRadius: 6))
                .padding(8)
        }
        .frame(height: 116)
    }

    private var startButton: some View {
        Button {
            isLive.toggle()
        } label: {
            Text(isLive ? "ON" : "START")
                .font(.system(size: 18, weight: .black))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 13)
                .foregroundStyle(.black)
                .background(.yellow, in: Capsule())
        }
        .buttonStyle(.plain)
    }
}

private struct WatchGrid: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        for index in 0...5 {
            let x = rect.width * CGFloat(index) / 5
            path.move(to: CGPoint(x: x, y: rect.minY))
            path.addLine(to: CGPoint(x: max(0, x - 36), y: rect.maxY))
        }
        for index in 0...5 {
            let y = rect.height * CGFloat(index) / 5
            path.move(to: CGPoint(x: rect.minX, y: y))
            path.addLine(to: CGPoint(x: rect.maxX, y: min(rect.maxY, y + 28)))
        }
        return path
    }
}

#Preview {
    WatchLiveWorkoutView()
}

