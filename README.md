# MacKeyWise

一个帮助 Windows 用户快速适应 Mac 快捷键的菜单栏 App。

当你在 Mac 上习惯性按下 Ctrl+C 时，MacKeyWise 会温和提醒你：

> 在 Mac 上，复制通常使用 ⌘C。

不是快捷键大全，而是一个实时的 Mac 按键教练。

**No keylogging. No tracking. 100% local. Open source.**

## 为什么做这个项目

很多 Windows 用户刚切换到 Mac 时，并不是不知道有快捷键，而是肌肉记忆还停留在 Ctrl、Alt、Win 这些组合上。MacKeyWise 的目标是让用户在真实使用场景中边用边学：按下熟悉的 Windows 快捷键时，立刻获得一个轻量提示，慢慢建立 macOS 的快捷键习惯。

## 功能特点

- 菜单栏常驻，不默认显示 Dock 图标
- 识别常见 Windows 习惯快捷键，例如 Ctrl+C、Ctrl+V、Alt+Tab
- 弹出不抢焦点的轻量 Toast，3 秒后自动消失
- 新手模式：每个快捷键最多提醒 3 次
- 安静模式：每个快捷键最多提醒 1 次
- 快捷键速查表，支持搜索
- 学习进度本地保存，可一键重置
- 清晰的权限说明和隐私说明
- 无账号、无云同步、无统计 SDK、无网络上传

## 安装方式

当前是 MVP 源码版本：

1. 下载或克隆本仓库
2. 使用 Xcode 打开 `MacKeyWise.xcodeproj`
3. 选择 `MacKeyWise` scheme
4. 点击 Run
5. 根据提示授予辅助功能或输入监听权限

首次运行后，App 会出现在 macOS 顶部菜单栏。

## 本地开发方式

环境建议：

- macOS 13+
- Xcode 15+
- Swift 5+

命令行构建：

```bash
xcodebuild -project MacKeyWise.xcodeproj -scheme MacKeyWise -configuration Debug build
```

主要文件结构：

```text
MacKeyWiseApp.swift          App 入口
MenuBarController.swift      菜单栏和窗口入口
KeyboardMonitor.swift        CGEventTap 全局快捷键监听
ShortcutMapping.swift        快捷键映射数据
ShortcutMatcher.swift        快捷键匹配逻辑
ToastWindowController.swift  Toast 窗口控制
ToastView.swift              Toast SwiftUI 视图
CheatSheetView.swift         快捷键速查表
SettingsView.swift           设置、隐私、权限说明
PermissionManager.swift      权限检查和系统设置跳转
AppSettings.swift            UserDefaults 设置和学习进度
```

## 权限说明

MacKeyWise 使用 `CGEventTap` 监听全局键盘事件，以便识别预设快捷键组合。不同 macOS 版本可能要求开启：

- 辅助功能 Accessibility
- 输入监听 Input Monitoring

你可以通过菜单栏中的「打开权限设置说明」查看引导。

如果授权后仍不能监听快捷键，请退出并重新打开 App。

## 隐私承诺

MacKeyWise 的隐私原则很简单：

- 不记录用户完整键盘输入
- 不保存原始 key events
- 不收集密码、聊天内容、网页输入等信息
- 不上传任何数据
- 不接入统计 SDK
- 不请求网络权限
- 只识别内置的常见快捷键组合
- 学习进度只保存在本机 `UserDefaults`
- 项目开源，方便用户审查代码

监听回调只读取 `keyCode` 和修饰键，用于和内置映射表即时匹配；匹配完成后事件信息立即丢弃，并继续交还给系统。

## 快捷键映射示例

| Windows | Mac | 说明 |
| --- | --- | --- |
| Ctrl + C | Command + C | 复制 |
| Ctrl + V | Command + V | 粘贴 |
| Ctrl + X | Command + X | 剪切 |
| Ctrl + Z | Command + Z | 撤销 |
| Ctrl + A | Command + A | 全选 |
| Ctrl + S | Command + S | 保存 |
| Ctrl + F | Command + F | 查找 |
| Alt + Tab | Command + Tab | 切换应用 |
| Ctrl + Alt + Delete | Command + Option + Esc | 强制退出应用 |
| Win + L | Control + Command + Q | 锁定屏幕 |
| Print Screen | Shift + Command + 5 | 截图和录屏工具 |
| File Explorer | Finder | 文件管理 |

## Roadmap

- 更多快捷键分类
- 英文界面和多语言支持
- 更细粒度的应用场景提示
- 自定义快捷键映射
- 菜单栏弹窗式设置页
- 更完善的测试覆盖
- 可选的发行包和自动更新方案

## Contributing

欢迎提交 issue、讨论快捷键映射、改进文案、补充测试或优化 UI。

建议贡献方向：

- 新增 Windows 到 Mac 的常见迁移场景
- 改进权限说明和隐私说明
- 优化 Toast 视觉和交互
- 增加单元测试
- 改善多语言结构

## License

MIT License. See [LICENSE](LICENSE).
