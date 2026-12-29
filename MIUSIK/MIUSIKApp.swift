import SwiftUI

@main
struct MIUSIKApp: App {
    var body: some Scene {
        WindowGroup {
            ZStack {
                Color(red: 4.0 / 255, green: 6.0 / 255, blue: 7.0 / 255)
                    .ignoresSafeArea()

                Text("Fase 1 lista")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Color(red: 227.0 / 255, green: 217.0 / 255, blue: 252.0 / 255))
                    .multilineTextAlignment(.center)
                    .padding()
                    .accessibilityAddTraits(.isHeader)
            }
            .preferredColorScheme(.dark)
        }
    }
}
