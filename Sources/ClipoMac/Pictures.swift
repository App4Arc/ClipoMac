#if DEBUG
import SwiftUI

/// Debug builds on GitHub's machines only: `ClipoMac --pictures <folder>` draws
/// the app's own windows with made-up clips, for the README and to see that they
/// look right.
@MainActor
enum Pictures {
    static func take() async {
        Prefs.registerDefaults()
        let back = Color(nsColor: .windowBackgroundColor)
        await save(SetupView().environmentObject(SetupModel()), SetupView.size, "setup")
        let store = ClipStore(folder: FileManager.default.temporaryDirectory.appendingPathComponent("ClipoMac-pictures"))
        store.pretend([
            ("The train leaves at 7:40 from platform 3", .text, "Messages", 1, false),
            ("https://app4arc.com", .text, "Safari", 4, true),
            ("/Users/me/Documents/Invoice January.pdf", .file, "Finder", 12, false),
            ("12 Lake Road, Dhaka 1205", .text, "Notes", 26, true),
            ("let total = items.reduce(0, +)", .text, "Xcode", 48, false),
            ("Eggs, rice, lentils, green chillies", .text, "Notes", 95, false),
            ("Thank you! See you on Sunday.", .text, "Mail", 180, false),
            ("/Users/me/Pictures/Hills.jpg\n/Users/me/Pictures/River.jpg", .file, "Finder", 300, false)
        ])
        let view = ContentView(onPick: { _ in }, onClose: {}).environmentObject(store)
        for dark in [false, true] { await save(view.background(back), ClipPanel.size, dark ? "panel-dark" : "panel", dark: dark) }
        store.showingSettings = true
        await save(view.background(back), ClipPanel.size, "settings")
        await save(SettingsView().environmentObject(store).frame(width: ClipPanel.size.width, height: 1150).background(back),
                   NSSize(width: ClipPanel.size.width, height: 1150), "settings-long")
        store.showingSettings = false
        Updates.shared.pretend(release("ClipoMac"))
        await save(view.background(back), ClipPanel.size, "panel-update")
        exit(0)
    }

    static var folder: String? {
        let arguments = CommandLine.arguments
        guard ProcessInfo.processInfo.environment["CI"] == "true",
              let flag = arguments.firstIndex(of: "--pictures"), flag + 1 < arguments.count else { return nil }
        return arguments[flag + 1]
    }

    private static func wait(_ seconds: Double) async { try? await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000)) }

    /// Twice as sharp as its size in points.
    private static func save(_ view: some View, _ size: NSSize?, _ name: String, dark: Bool = false) async {
        let host = NSHostingView(rootView: view)
        host.frame.size = size ?? host.fittingSize
        let window = NSWindow(contentRect: host.frame, styleMask: [.borderless], backing: .buffered, defer: false)
        window.isReleasedWhenClosed = false
        window.appearance = NSAppearance(named: dark ? .darkAqua : .aqua)
        window.contentView = host
        window.orderFrontRegardless()
        await wait(2.5)
        let size = host.bounds.size
        let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(size.width * 2), pixelsHigh: Int(size.height * 2), bitsPerSample: 8,
                                      samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
        bitmap.size = size
        host.cacheDisplay(in: host.bounds, to: bitmap)
        try! bitmap.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: folder!).appendingPathComponent(name + ".png"))
        window.close()
    }

    private static func release(_ app: String) -> Release {
        let link = "https://github.com/App4Arc/\(app)/releases/download/v1.0.0/\(app).dmg"
        let json: [String: Any] = ["tag_name": "v1.0.0", "body": "Build 999", "assets": [["name": "\(app).dmg", "browser_download_url": link]]]
        return Release(json: try! JSONSerialization.data(withJSONObject: json), repository: "App4Arc/\(app)", file: "\(app).dmg")!
    }
}
#endif
