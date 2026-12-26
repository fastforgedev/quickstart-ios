import SwiftUI

@main
struct QuickstartIOSApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 12) {
                Text("Hello, Fastforge + iOS!")
                    .font(.title2.bold())
                Text("Packaged and published with Fastforge.")
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}
