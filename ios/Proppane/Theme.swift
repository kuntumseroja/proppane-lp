import SwiftUI

enum ProppaneTheme {
    static let teal = Color(red: 15 / 255, green: 118 / 255, blue: 110 / 255)
    static let tealBright = Color(red: 20 / 255, green: 184 / 255, blue: 166 / 255)
    static let ink = Color(red: 20 / 255, green: 28 / 255, blue: 36 / 255)
    static let inkSoft = Color(red: 58 / 255, green: 70 / 255, blue: 84 / 255)
    static let gold = Color(red: 180 / 255, green: 83 / 255, blue: 9 / 255)
    static let paper = Color(red: 230 / 255, green: 235 / 255, blue: 240 / 255)
    static let surface = Color(red: 244 / 255, green: 246 / 255, blue: 248 / 255)

    static let cardRadius: CGFloat = 22
    static let chipRadius: CGFloat = 14
}

struct CrystalBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.90, green: 0.95, blue: 0.96),
                    Color(red: 0.82, green: 0.88, blue: 0.91),
                    Color(red: 0.76, green: 0.84, blue: 0.86)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(ProppaneTheme.tealBright.opacity(0.28))
                .frame(width: 280, height: 280)
                .blur(radius: 40)
                .offset(x: 120, y: -220)

            Circle()
                .fill(Color.white.opacity(0.55))
                .frame(width: 220, height: 220)
                .blur(radius: 30)
                .offset(x: -140, y: -40)

            Circle()
                .fill(ProppaneTheme.teal.opacity(0.18))
                .frame(width: 260, height: 260)
                .blur(radius: 50)
                .offset(x: 80, y: 280)
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }
}

struct ContentCard<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: ProppaneTheme.cardRadius, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: ProppaneTheme.cardRadius, style: .continuous)
                    .strokeBorder(.white.opacity(0.45), lineWidth: 1)
            }
    }
}
