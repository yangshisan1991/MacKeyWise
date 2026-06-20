import Foundation
import CoreGraphics

struct ShortcutMapping: Identifiable {
    let id: String
    let windowsShortcut: String
    let macShortcut: String
    let title: String
    let explanation: String
    let memoryTip: String
    let category: String
    let eventSignature: ShortcutSignature?
}

struct ShortcutSignature {
    let keyCode: CGKeyCode
    let requiredFlags: CGEventFlags

    func matches(keyCode: CGKeyCode, flags: CGEventFlags) -> Bool {
        self.keyCode == keyCode && flags.normalizedShortcutFlags == requiredFlags.normalizedShortcutFlags
    }
}

extension CGEventFlags {
    var normalizedShortcutFlags: CGEventFlags {
        intersection([.maskControl, .maskCommand, .maskAlternate, .maskShift])
    }
}

enum KeyCode {
    static let a: CGKeyCode = 0
    static let s: CGKeyCode = 1
    static let f: CGKeyCode = 3
    static let z: CGKeyCode = 6
    static let x: CGKeyCode = 7
    static let c: CGKeyCode = 8
    static let v: CGKeyCode = 9
    static let l: CGKeyCode = 37
    static let tab: CGKeyCode = 48
    static let forwardDelete: CGKeyCode = 117
    static let printScreen: CGKeyCode = 105
}

extension ShortcutMapping {
    static let defaultMappings: [ShortcutMapping] = [
        .init(
            id: "ctrl-c",
            windowsShortcut: "Ctrl + C",
            macShortcut: "Command + C",
            title: "在 Mac 上使用 ⌘C",
            explanation: "复制。在 Mac 上，大多数应用里的复制快捷键是 ⌘C，而不是 Ctrl+C。",
            memoryTip: "把 Command 键当作 Mac 上最常用的主修饰键。",
            category: "编辑",
            eventSignature: .init(keyCode: KeyCode.c, requiredFlags: .maskControl)
        ),
        .init(
            id: "ctrl-v",
            windowsShortcut: "Ctrl + V",
            macShortcut: "Command + V",
            title: "在 Mac 上使用 ⌘V",
            explanation: "粘贴。Windows 的 Ctrl+V 通常对应 Mac 的 ⌘V。",
            memoryTip: "复制、粘贴、剪切在 Mac 上通常都从 Ctrl 换成 Command。",
            category: "编辑",
            eventSignature: .init(keyCode: KeyCode.v, requiredFlags: .maskControl)
        ),
        .init(
            id: "ctrl-x",
            windowsShortcut: "Ctrl + X",
            macShortcut: "Command + X",
            title: "在 Mac 上使用 ⌘X",
            explanation: "剪切。Windows 的 Ctrl+X 通常对应 Mac 的 ⌘X。",
            memoryTip: "X 像剪刀，键不变，修饰键换成 Command。",
            category: "编辑",
            eventSignature: .init(keyCode: KeyCode.x, requiredFlags: .maskControl)
        ),
        .init(
            id: "ctrl-z",
            windowsShortcut: "Ctrl + Z",
            macShortcut: "Command + Z",
            title: "在 Mac 上使用 ⌘Z",
            explanation: "撤销。Windows 的 Ctrl+Z 通常对应 Mac 的 ⌘Z。",
            memoryTip: "撤销仍然是 Z，只是主修饰键换成 ⌘。",
            category: "编辑",
            eventSignature: .init(keyCode: KeyCode.z, requiredFlags: .maskControl)
        ),
        .init(
            id: "ctrl-a",
            windowsShortcut: "Ctrl + A",
            macShortcut: "Command + A",
            title: "在 Mac 上使用 ⌘A",
            explanation: "全选。Windows 的 Ctrl+A 通常对应 Mac 的 ⌘A。",
            memoryTip: "A 是 All，Mac 上用 Command 触发应用命令。",
            category: "编辑",
            eventSignature: .init(keyCode: KeyCode.a, requiredFlags: .maskControl)
        ),
        .init(
            id: "ctrl-s",
            windowsShortcut: "Ctrl + S",
            macShortcut: "Command + S",
            title: "在 Mac 上使用 ⌘S",
            explanation: "保存。Windows 的 Ctrl+S 通常对应 Mac 的 ⌘S。",
            memoryTip: "保存还是 S，记住 Mac 的主修饰键是 Command。",
            category: "文件",
            eventSignature: .init(keyCode: KeyCode.s, requiredFlags: .maskControl)
        ),
        .init(
            id: "ctrl-f",
            windowsShortcut: "Ctrl + F",
            macShortcut: "Command + F",
            title: "在 Mac 上使用 ⌘F",
            explanation: "查找。Windows 的 Ctrl+F 通常对应 Mac 的 ⌘F。",
            memoryTip: "Find 的字母不变，换成 ⌘F。",
            category: "查找",
            eventSignature: .init(keyCode: KeyCode.f, requiredFlags: .maskControl)
        ),
        .init(
            id: "alt-tab",
            windowsShortcut: "Alt + Tab",
            macShortcut: "Command + Tab",
            title: "在 Mac 上使用 ⌘Tab",
            explanation: "切换应用。Windows 用 Alt+Tab，Mac 通常用 ⌘Tab 在应用之间切换。",
            memoryTip: "Tab 仍然负责切换，Mac 上由 Command 带路。",
            category: "系统",
            eventSignature: .init(keyCode: KeyCode.tab, requiredFlags: .maskAlternate)
        ),
        .init(
            id: "ctrl-alt-delete",
            windowsShortcut: "Ctrl + Alt + Delete",
            macShortcut: "Command + Option + Esc",
            title: "在 Mac 上使用 ⌘⌥Esc",
            explanation: "强制退出应用。在 Mac 上可以用 ⌘⌥Esc 打开强制退出窗口。",
            memoryTip: "Mac 的强制退出不是 Delete，而是 Esc。",
            category: "系统",
            eventSignature: .init(keyCode: KeyCode.forwardDelete, requiredFlags: [.maskControl, .maskAlternate])
        ),
        .init(
            id: "win-l",
            windowsShortcut: "Win + L",
            macShortcut: "Control + Command + Q",
            title: "在 Mac 上使用 ⌃⌘Q",
            explanation: "锁定屏幕。Windows 常用 Win+L，Mac 可以使用 ⌃⌘Q。",
            memoryTip: "Q 可以理解为 quickly lock，锁屏需要 Control 和 Command 一起按。",
            category: "系统",
            eventSignature: .init(keyCode: KeyCode.l, requiredFlags: .maskCommand)
        ),
        .init(
            id: "print-screen",
            windowsShortcut: "Print Screen",
            macShortcut: "Shift + Command + 5",
            title: "在 Mac 上使用 ⇧⌘5",
            explanation: "打开截图和录屏工具。Mac 上可以使用 ⇧⌘5 打开截图工具。",
            memoryTip: "Mac 截图工具集中在 Shift + Command + 数字键。",
            category: "系统",
            eventSignature: .init(keyCode: KeyCode.printScreen, requiredFlags: [])
        ),
        .init(
            id: "file-explorer",
            windowsShortcut: "File Explorer",
            macShortcut: "Finder",
            title: "在 Mac 上使用 Finder",
            explanation: "Windows 的文件资源管理器，在 Mac 上对应 Finder。",
            memoryTip: "找文件时打开 Finder，它就是 Mac 的文件管理入口。",
            category: "概念",
            eventSignature: nil
        )
    ]
}
