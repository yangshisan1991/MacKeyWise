import SwiftUI

struct ToastView: View {
    let mapping: ShortcutMapping
    let reminderCount: Int
    let maxCount: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: "lightbulb")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.yellow)

                Text(mapping.title)
                    .font(.headline)
                    .lineLimit(1)
            }

            Text(shortExplanation)
                .font(.body)
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)

            Text("提示 \(reminderCount)/\(maxCount) · 之后会自动减少提醒")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(18)
        .frame(width: 380, alignment: .leading)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .strokeBorder(Color.primary.opacity(0.08))
        )
        .padding(1)
    }

    private var shortExplanation: String {
        "Windows 的 \(mapping.windowsShortcut) 通常对应 Mac 的 \(mapping.macShortcut)。"
    }
}
