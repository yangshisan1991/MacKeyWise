import Foundation

enum ReminderMode: String, CaseIterable, Identifiable {
    case beginner
    case quiet

    var id: String { rawValue }

    var title: String {
        switch self {
        case .beginner: return "新手模式"
        case .quiet: return "安静模式"
        }
    }

    var maxReminderCount: Int {
        switch self {
        case .beginner: return 3
        case .quiet: return 1
        }
    }
}

final class AppSettings: ObservableObject {
    private enum Key {
        static let remindersEnabled = "settings.remindersEnabled"
        static let reminderMode = "settings.reminderMode"
        static let didShowFirstRunPermissionGuide = "settings.didShowFirstRunPermissionGuide"
    }

    @Published var remindersEnabled: Bool {
        didSet { defaults.set(remindersEnabled, forKey: Key.remindersEnabled) }
    }

    @Published var reminderMode: ReminderMode {
        didSet { defaults.set(reminderMode.rawValue, forKey: Key.reminderMode) }
    }

    var shouldShowFirstRunPermissionGuide: Bool {
        get { !defaults.bool(forKey: Key.didShowFirstRunPermissionGuide) }
        set { defaults.set(!newValue, forKey: Key.didShowFirstRunPermissionGuide) }
    }

    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults

        if defaults.object(forKey: Key.remindersEnabled) == nil {
            defaults.set(true, forKey: Key.remindersEnabled)
        }

        remindersEnabled = defaults.bool(forKey: Key.remindersEnabled)
        reminderMode = ReminderMode(rawValue: defaults.string(forKey: Key.reminderMode) ?? "") ?? .beginner
    }
}

final class ReminderStore {
    private let defaults: UserDefaults
    private let prefix = "reminderCount."

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func count(for mappingID: String) -> Int {
        defaults.integer(forKey: prefix + mappingID)
    }

    @discardableResult
    func increment(for mappingID: String) -> Int {
        let next = count(for: mappingID) + 1
        defaults.set(next, forKey: prefix + mappingID)
        return next
    }

    func reset() {
        for key in defaults.dictionaryRepresentation().keys where key.hasPrefix(prefix) {
            defaults.removeObject(forKey: key)
        }
    }
}
