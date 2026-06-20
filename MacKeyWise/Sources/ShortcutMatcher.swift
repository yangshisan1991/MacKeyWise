import Foundation
import CoreGraphics

final class ShortcutMatcher {
    private let mappings: [ShortcutMapping]

    init(mappings: [ShortcutMapping]) {
        self.mappings = mappings
    }

    func match(keyCode: CGKeyCode, flags: CGEventFlags) -> ShortcutMapping? {
        mappings.first { mapping in
            mapping.eventSignature?.matches(keyCode: keyCode, flags: flags) == true
        }
    }
}
