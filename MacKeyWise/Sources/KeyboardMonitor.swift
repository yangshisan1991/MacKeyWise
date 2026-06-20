import AppKit
import Combine

final class KeyboardMonitor {
    private let settings: AppSettings
    private let matcher: ShortcutMatcher
    private let reminderStore: ReminderStore
    private let onMatch: (ShortcutMapping, Int, Int) -> Void

    private var eventTap: CFMachPort?
    private var runLoopSource: CFRunLoopSource?
    private var cancellables: Set<AnyCancellable> = []

    init(
        settings: AppSettings,
        matcher: ShortcutMatcher,
        reminderStore: ReminderStore,
        onMatch: @escaping (ShortcutMapping, Int, Int) -> Void
    ) {
        self.settings = settings
        self.matcher = matcher
        self.reminderStore = reminderStore
        self.onMatch = onMatch
    }

    func start() {
        stop()

        let mask = (1 << CGEventType.keyDown.rawValue)
        let refcon = Unmanaged.passUnretained(self).toOpaque()

        guard let tap = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .listenOnly,
            eventsOfInterest: CGEventMask(mask),
            callback: KeyboardMonitor.eventCallback,
            userInfo: refcon
        ) else {
            return
        }

        eventTap = tap
        runLoopSource = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, tap, 0)

        if let runLoopSource {
            CFRunLoopAddSource(CFRunLoopGetMain(), runLoopSource, .commonModes)
        }

        CGEvent.tapEnable(tap: tap, enable: true)
    }

    func stop() {
        if let eventTap {
            CGEvent.tapEnable(tap: eventTap, enable: false)
        }

        if let runLoopSource {
            CFRunLoopRemoveSource(CFRunLoopGetMain(), runLoopSource, .commonModes)
        }

        runLoopSource = nil
        eventTap = nil
    }

    private func handle(event: CGEvent) {
        guard settings.remindersEnabled else { return }

        let keyCode = CGKeyCode(event.getIntegerValueField(.keyboardEventKeycode))
        guard let mapping = matcher.match(keyCode: keyCode, flags: event.flags) else { return }

        let limit = settings.reminderMode.maxReminderCount
        guard reminderStore.count(for: mapping.id) < limit else { return }

        let nextCount = reminderStore.increment(for: mapping.id)
        DispatchQueue.main.async { [onMatch] in
            onMatch(mapping, nextCount, limit)
        }
    }

    private static let eventCallback: CGEventTapCallBack = { proxy, type, event, refcon in
        guard type == .keyDown, let refcon else {
            return Unmanaged.passUnretained(event)
        }

        let monitor = Unmanaged<KeyboardMonitor>.fromOpaque(refcon).takeUnretainedValue()
        monitor.handle(event: event)

        return Unmanaged.passUnretained(event)
    }
}
