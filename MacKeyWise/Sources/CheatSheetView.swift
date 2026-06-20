import SwiftUI

struct CheatSheetView: View {
    let mappings: [ShortcutMapping]
    @State private var query = ""

    private var filteredMappings: [ShortcutMapping] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return mappings }

        return mappings.filter {
            $0.windowsShortcut.localizedCaseInsensitiveContains(trimmed)
            || $0.macShortcut.localizedCaseInsensitiveContains(trimmed)
            || $0.title.localizedCaseInsensitiveContains(trimmed)
            || $0.explanation.localizedCaseInsensitiveContains(trimmed)
            || $0.category.localizedCaseInsensitiveContains(trimmed)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            header

            TextField("搜索快捷键、功能或分类", text: $query)
                .textFieldStyle(.roundedBorder)

            ScrollView {
                LazyVStack(spacing: 10) {
                    ForEach(filteredMappings) { mapping in
                        ShortcutRow(mapping: mapping)
                    }
                }
                .padding(.bottom, 8)
            }
        }
        .padding(24)
        .frame(minWidth: 760, minHeight: 520)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("快捷键速查表")
                .font(.largeTitle.bold())
            Text("从 Windows 习惯映射到 macOS 操作。第一版默认中文，数据结构已为后续扩展预留。")
                .foregroundStyle(.secondary)
        }
    }
}

private struct ShortcutRow: View {
    let mapping: ShortcutMapping

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            VStack(alignment: .leading, spacing: 6) {
                Text(mapping.category)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(mapping.windowsShortcut)
                    .font(.system(.body, design: .rounded).weight(.semibold))
            }
            .frame(width: 140, alignment: .leading)

            Image(systemName: "arrow.right")
                .foregroundStyle(.secondary)
                .padding(.top, 22)

            VStack(alignment: .leading, spacing: 6) {
                Text(mapping.macShortcut)
                    .font(.system(.body, design: .rounded).weight(.semibold))
                Text(mapping.explanation)
                    .foregroundStyle(.primary)
                Text("记忆技巧：\(mapping.memoryTip)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(Color(nsColor: .controlBackgroundColor), in: RoundedRectangle(cornerRadius: 8))
    }
}
