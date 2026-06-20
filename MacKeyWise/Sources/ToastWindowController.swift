import AppKit
import SwiftUI

final class ToastWindowController {
    private var window: NSPanel?
    private var hideWorkItem: DispatchWorkItem?

    func show(mapping: ShortcutMapping, reminderCount: Int, maxCount: Int) {
        hideWorkItem?.cancel()

        let content = ToastView(mapping: mapping, reminderCount: reminderCount, maxCount: maxCount)
        let hostingView = NSHostingView(rootView: content)
        let size = NSSize(width: 380, height: 140)

        let panel = window ?? NSPanel(
            contentRect: NSRect(origin: .zero, size: size),
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )

        panel.contentView = hostingView
        panel.setContentSize(size)
        panel.level = .floating
        panel.collectionBehavior = [.canJoinAllSpaces, .transient, .ignoresCycle]
        panel.hidesOnDeactivate = false
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = true
        panel.ignoresMouseEvents = true

        position(panel: panel)
        panel.orderFrontRegardless()
        window = panel

        let workItem = DispatchWorkItem { [weak self] in
            self?.window?.orderOut(nil)
        }
        hideWorkItem = workItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 3, execute: workItem)
    }

    private func position(panel: NSPanel) {
        guard let screen = NSScreen.main else { return }
        let visible = screen.visibleFrame
        let frame = panel.frame
        let origin = NSPoint(
            x: visible.maxX - frame.width - 24,
            y: visible.maxY - frame.height - 24
        )
        panel.setFrameOrigin(origin)
    }
}
