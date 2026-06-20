import SwiftUI

@main
struct MacKeyWiseApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    var body: some Scene {
        Settings {
            SettingsView(
                settings: appDelegate.settings,
                permissionManager: appDelegate.permissionManager
            )
        }
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    let settings = AppSettings()
    let permissionManager = PermissionManager()

    private var menuBarController: MenuBarController?
    private var keyboardMonitor: KeyboardMonitor?
    private let reminderStore = ReminderStore()
    private let toastController = ToastWindowController()

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)

        let mappings = ShortcutMapping.defaultMappings
        let matcher = ShortcutMatcher(mappings: mappings)

        keyboardMonitor = KeyboardMonitor(
            settings: settings,
            matcher: matcher,
            reminderStore: reminderStore,
            onMatch: { [weak self] mapping, count, limit in
                self?.toastController.show(mapping: mapping, reminderCount: count, maxCount: limit)
            }
        )

        menuBarController = MenuBarController(
            settings: settings,
            permissionManager: permissionManager,
            reminderStore: reminderStore,
            keyboardMonitor: keyboardMonitor,
            mappings: mappings
        )

        if settings.shouldShowFirstRunPermissionGuide {
            menuBarController?.showPermissionGuide()
            settings.shouldShowFirstRunPermissionGuide = false
        }

        keyboardMonitor?.start()
    }

    func applicationWillTerminate(_ notification: Notification) {
        keyboardMonitor?.stop()
    }
}
