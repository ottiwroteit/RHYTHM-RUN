import SwiftUI

struct CommunityView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 18) {
                RhythmHeader(title: "Club", trailing: "FREE")

                CommunityPoster(
                    title: "Run Together",
                    subtitle: "Morning Garden Cafe - 6:30 AM",
                    imageName: "figure.run",
                    color: RhythmTheme.slate
                )

                CommunityPoster(
                    title: "Trail Run 5K",
                    subtitle: "Saturday - City Park",
                    imageName: "figure.hiking",
                    color: RhythmTheme.mint
                )

                challengeCard
            }
            .padding(16)
            .padding(.bottom, 28)
        }
        .background(RhythmTheme.background.ignoresSafeArea())
    }

    private var challengeCard: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("JANUARY")
                .font(.system(size: 44, weight: .black, design: .rounded))
            HStack {
                VStack(alignment: .leading) {
                    Text("SAT 11")
                        .font(.caption.weight(.black))
                    Text("Morning Ridge Run")
                        .font(.headline.weight(.black))
                    Text("Pinecrest Valley Trail")
                        .font(.caption)
                        .foregroundStyle(RhythmTheme.secondaryText)
                }
                Spacer()
                Text("5K")
                    .font(.largeTitle.weight(.black))
                    .foregroundStyle(RhythmTheme.orange)
            }
        }
        .foregroundStyle(.white)
        .rhythmCard()
    }
}

private struct CommunityPoster: View {
    let title: String
    let subtitle: String
    let imageName: String
    let color: Color

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [color.opacity(0.9), RhythmTheme.panel, .black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Image(systemName: imageName)
                .font(.system(size: 130, weight: .thin))
                .foregroundStyle(.white.opacity(0.14))
                .offset(x: 150, y: -30)

            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("COMMUNITY EVENT")
                    Spacer()
                    Text("FREE ENTRY")
                }
                .font(.caption2.weight(.black))
                .foregroundStyle(.white.opacity(0.74))

                Spacer()

                Text(title)
                    .font(.system(size: 42, weight: .black, design: .rounded))
                    .minimumScaleFactor(0.75)
                Text(subtitle)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.78))
            }
            .foregroundStyle(.white)
            .padding(18)
        }
        .frame(height: 240)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

