import SwiftUI

enum AppFonts {
    static let regular = "PressStart2P-Regular"

    static func body(_ size: CGFloat) -> Font {
        .custom(regular, size: size, relativeTo: .body)
    }
}

@main struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .font(.custom("PressStart2P-Regular", size: 12))
        }
    }
}
