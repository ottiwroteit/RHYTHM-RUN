import SwiftUI

enum RhythmTheme {
    static let background = Color(hex: 0x111111)
    static let panel = Color(hex: 0x1B1B1B)
    static let panelRaised = Color(hex: 0x242424)
    static let line = Color.white.opacity(0.12)
    static let primaryText = Color.white
    static let secondaryText = Color.white.opacity(0.62)
    static let mutedText = Color.white.opacity(0.38)
    static let orange = Color(hex: 0xFF2F10)
    static let orangeDeep = Color(hex: 0xB71908)
    static let yellow = Color(hex: 0xF4FF19)
    static let mint = Color(hex: 0xB9D7B2)
    static let slate = Color(hex: 0x93A2A3)
}

extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            red: Double((hex >> 16) & 0xff) / 255,
            green: Double((hex >> 8) & 0xff) / 255,
            blue: Double(hex & 0xff) / 255,
            opacity: alpha
        )
    }
}

extension Sport {
    var accent: Color {
        switch self {
        case .running: RhythmTheme.orange
        case .hiking: RhythmTheme.mint
        case .cycling: RhythmTheme.slate
        }
    }
}

extension View {
    func rhythmCard(radius: CGFloat = 8) -> some View {
        padding(14)
            .background(RhythmTheme.panel, in: RoundedRectangle(cornerRadius: radius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .stroke(RhythmTheme.line, lineWidth: 1)
            )
    }
}

