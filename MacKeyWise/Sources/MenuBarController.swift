import AppKit
import SwiftUI

final class MenuBarController: NSObject {
    private let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
    private let settings: AppSettings
    private let permissionManager: PermissionManager
    private let reminderStore: ReminderStore
    private weak var keyboardMonitor: KeyboardMonitor?
    private let mappings: [ShortcutMapping]

    private var cheatSheetWindow: NSWindow?
    private var settingsWindow: NSWindow?
    private var permissionWindow: NSWindow?
    private var privacyWindow: NSWindow?

    init(
        settings: AppSettings,
        permissionManager: PermissionManager,
        reminderStore: ReminderStore,
        keyboardMonitor: KeyboardMonitor?,
        mappings: [ShortcutMapping]
    ) {
        self.settings = settings
        self.permissionManager = permissionManager
        self.reminderStore = reminderStore
        self.keyboardMonitor = keyboardMonitor
        self.mappings = mappings
        super.init()
        configureStatusItem()
        rebuildMenu()
    }

    func showPermissionGuide() {
        showWindow(
            existingWindow: &permissionWindow,
            title: "权限设置说明",
            size: NSSize(width: 560, height: 520),
            rootView: PermissionGuideView(permissionManager: permissionManager)
        )
    }

    private func configureStatusItem() {
        statusItem.button?.image = NSImage(systemSymbolName: "command", accessibilityDescription: "MacKeyWise")
        statusItem.button?.imagePosition = .imageOnly
    }

    private func rebuildMenu() {
        let menu = NSMenu()

        let enabledItem = NSMenuItem(
            title: settings.remindersEnabled ? "暂停快捷键提醒" : "开启快捷键提醒",
            action: #selector(toggleReminders),
            keyEquivalent: ""
        )
        enabledItem.target = self
        menu.addItem(enabledItem)

        let modeItem = NSMenuItem(
            title: settings.reminderMode == .beginner ? "切换到安静模式" : "切换到新手模式",
            action: #selector(toggleMode),
            keyEquivalent: ""
        )
        modeItem.target = self
        menu.addItem(modeItem)

        menu.addItem(.separator())
        menu.addItem(menuItem("打开快捷键速查表", #selector(openCheatSheet)))
        menu.addItem(menuItem("重置学习进度", #selector(resetProgress)))
        menu.addItem(.separator())
        menu.addItem(menuItem("打开隐私说明", #selector(openPrivacyGuide)))
        menu.addItem(menuItem("打开权限设置说明", #selector(openPermissionGuide)))
        menu.addItem(.separator())
        menu.addItem(menuItem("退出 App", #selector(quit)))

        statusItem.menu = menu
    }

    private func menuItem(_ title: String, _ action: Selector) -> NSMenuItem {
        let item = NSMenuItem(title: title, action: action, keyEquivalent: "")
        item.target = self
        return item
    }

    @objc private func toggleReminders() {
        settings.remindersEnabled.toggle()
        rebuildMenu()
    }

    @objc private func toggleMode() {
        settings.reminderMode = settings.reminderMode == .beginner ? .quiet : .beginner
        rebuildMenu()
    }

    @objc private func openCheatSheet() {
        showWindow(
            existingWindow: &cheatSheetWindow,
            title: "MacKeyWise 快捷键速查表",
            size: NSSize(width: 880, height: 620),
            rootView: CheatSheetView(mappings: mappings)
        )
    }

    @objc private func resetProgress() {
        reminderStore.reset()
    }

    @objc private func openPrivacyGuide() {
        showWindow(
            existingWindow: &privacyWindow,
            title: "隐私说明",
            size: NSSize(width: 560, height: 460),
            rootView: PrivacyView()
        )
    }

    @objc private func openPermissionGuide() {
        showPermissionGuide()
    }

    @objc private func quit() {
        keyboardMonitor?.stop()
        NSApp.terminate(nil)
    }

    private func showWindow<Content: View>(
        existingWindow: inout NSWindow?,
        title: String,
        size: NSSize,
        rootView: Content
    ) {
        if let existingWindow {
            existingWindow.makeKeyAndOrderFront(nil)
            NSApp.activate(ignoringOtherApps: true)
            return
        }

        let window = NSWindow(
            contentRect: NSRect(origin: .zero, size: size),
            styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered,
            defer: false
        )
        window.title = title
        window.center()
        window.contentView = NSHostingView(rootView: rootView)
        window.isReleasedWhenClosed = false
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
        existingWindow = window
    }
}
