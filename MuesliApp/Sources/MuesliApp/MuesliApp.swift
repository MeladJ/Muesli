import SwiftUI
import AppKit

@main
struct MuesliApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 800, minHeight: 600)
        }
        .windowStyle(.titleBar)
        .windowToolbarStyle(.unified)
        .commands {
            // Add custom menu commands here
            CommandGroup(replacing: .appInfo) {
                Button("About MuesliApp") {
                    showAboutWindow()
                }
            }
        }
    }
    
    private func showAboutWindow() {
        let alert = NSAlert()
        alert.messageText = "MuesliApp"
        alert.informativeText = "Version 1.0.0\n\nA native macOS application built with Swift and SwiftUI."
        alert.alertStyle = .informational
        alert.addButton(withTitle: "OK")
        alert.runModal()
    }
}
