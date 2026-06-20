import SwiftUI

struct SettingsView: View {
    @ObservedObject var settings: AppSettings
    @ObservedObject var permissionManager: PermissionManager

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("MacKeyWise 设置")
                .font(.title.bold())

            Toggle("开启快捷键提醒", isOn: $settings.remindersEnabled)

            Picker("提醒模式", selection: $settings.reminderMode) {
                ForEach(ReminderMode.allCases) { mode in
                    Text(mode.title).tag(mode)
                }
            }
            .pickerStyle(.segmented)

            Divider()

            HStack {
                Label(
                    permissionManager.isAccessibilityTrusted ? "已获得辅助功能权限" : "需要辅助功能 / 输入监听权限",
                    systemImage: permissionManager.isAccessibilityTrusted ? "checkmark.circle.fill" : "exclamationmark.triangle.fill"
                )
                .foregroundStyle(permissionManager.isAccessibilityTrusted ? .green : .orange)

                Spacer()

                Button("刷新") {
                    permissionManager.refresh()
                }
                Button("打开系统设置") {
                    permissionManager.openAccessibilitySettings()
                }
            }

            Text("MacKeyWise 只匹配预设快捷键组合，不记录文字输入，不保存原始按键事件，不上传任何数据。")
                .foregroundStyle(.secondary)

            Spacer()
        }
        .padding(24)
        .frame(width: 520, height: 300)
    }
}

struct PermissionGuideView: View {
    @ObservedObject var permissionManager: PermissionManager

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("权限设置说明")
                .font(.largeTitle.bold())

            Text("为了在你按下 Windows 习惯快捷键时给出提醒，MacKeyWise 需要 macOS 的辅助功能或输入监听权限。")
                .font(.body)

            VStack(alignment: .leading, spacing: 10) {
                Label("不记录输入内容", systemImage: "keyboard")
                Label("不收集密码、聊天内容、网页输入等信息", systemImage: "lock.shield")
                Label("只识别内置的常见快捷键组合", systemImage: "checklist")
                Label("学习进度只保存在本机 UserDefaults", systemImage: "externaldrive")
                Label("项目开源，方便用户审查代码", systemImage: "curlybraces")
            }

            HStack {
                Button("请求权限") {
                    permissionManager.requestAccessibilityPermission()
                }
                Button("打开辅助功能设置") {
                    permissionManager.openAccessibilitySettings()
                }
                Button("打开输入监听设置") {
                    permissionManager.openInputMonitoringSettings()
                }
            }

            Text("如果开启权限后仍未生效，请退出并重新打开 MacKeyWise。不同 macOS 版本对 CGEventTap 的权限归类可能不同。")
                .font(.caption)
                .foregroundStyle(.secondary)

            Spacer()
        }
        .padding(24)
    }
}

struct PrivacyView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("隐私说明")
                .font(.largeTitle.bold())

            Text("MacKeyWise 的设计原则是 No keylogging. No tracking. 100% local.")
                .font(.headline)

            VStack(alignment: .leading, spacing: 10) {
                Label("不会保存完整键盘输入", systemImage: "xmark.circle")
                Label("不会保存原始 key event 日志", systemImage: "xmark.circle")
                Label("不会上传任何数据", systemImage: "xmark.circle")
                Label("不会接入统计 SDK", systemImage: "xmark.circle")
                Label("只把每个快捷键的提醒次数保存在 UserDefaults", systemImage: "checkmark.circle")
            }

            Text("事件监听回调中只读取 keyCode 和修饰键，用于和内置快捷键表做即时匹配；匹配结束后事件会被丢弃，并继续交还给系统。")
                .foregroundStyle(.secondary)

            Spacer()
        }
        .padding(24)
    }
}
