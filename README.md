# Claude Code 通知音效配置

为 [Claude Code](https://claude.ai/code) CLI 设置有趣的自定义通知音效，在任务完成、需要输入、权限请求、任务中断时播放不同的声音。

## 音效列表

| 事件 | 音效 | 说明 |
|------|------|------|
| `Stop` (任务完成) | 打字机.aiff | Claude 完成任务时播放 |
| `Notification` (需要关注) | 拔刀声.aiff | Claude 等待确认或输入时播放 |
| `PermissionRequest` (权限请求) | 拔刀声.aiff | 请求执行操作权限时播放 |
| `StopFailure` (任务中断) | 窜天猴声音.aiff | 任务出错或被中断时播放 |

## 快速安装

### 前置条件

- macOS（使用 `afplay` 播放音频）
- 可选：[terminal-notifier](https://github.com/juleschber/terminal-notifier)（用于系统通知弹窗）

```bash
# 安装 terminal-notifier（可选，用于系统通知弹窗）
brew install terminal-notifier
```

### 一键安装

```bash
git clone https://github.com/jccc95/claude-code-sound-config.git
cd claude-code-sound-config
chmod +x install.sh
./install.sh
```

### 手动安装

1. 复制音效文件：

```bash
mkdir -p ~/.claude/sounds
cp sounds/*.aiff ~/.claude/sounds/
```

2. 将 `settings-template.json` 中的 `hooks` 部分合并到 `~/.claude/settings.json`：

```bash
# 如果 settings.json 不存在，直接复制
cp settings-template.json ~/.claude/settings.json

# 如果已有配置，需要手动合并 hooks 部分
```

3. 重启 Claude Code 使配置生效。

## 自定义

### 替换音效

将你自己的 `.aiff` 或 `.mp3` 文件放入 `~/.claude/sounds/`，然后修改 `settings.json` 中的文件名即可。

支持的音频格式：`.aiff`、`.mp3`、`.wav`、`.m4a`

### 修改通知文案

编辑 `settings.json` 中 `terminal-notifier` 的 `-title`、`-subtitle`、`-message` 参数。

### 只用音效（不要系统通知）

删除命令中的 `terminal-notifier ... ;` 部分，只保留 `afplay` 命令即可。

## 配置说明

配置位于 `~/.claude/settings.json` 的 `hooks` 字段。每个 hook 绑定一个 Claude Code 事件：

```json
{
  "hooks": {
    "Stop": [{ "hooks": [{ "type": "command", "command": "afplay ~/.claude/sounds/打字机.aiff" }] }],
    "Notification": [{ "hooks": [{ "type": "command", "command": "afplay ~/.claude/sounds/拔刀声.aiff" }] }],
    "PermissionRequest": [{ "hooks": [{ "type": "command", "command": "afplay ~/.claude/sounds/拔刀声.aiff" }] }],
    "StopFailure": [{ "hooks": [{ "type": "command", "command": "afplay ~/.claude/sounds/窜天猴声音.aiff" }] }]
  }
}
```

## 文件结构

```
claude-code-sound-config/
├── README.md                 # 本文件
├── install.sh                # 一键安装脚本
├── settings-template.json    # hooks 配置模板
└── sounds/
    ├── 打字机.aiff           # 任务完成音效
    ├── 拔刀声.aiff           # 需要关注音效
    └── 窜天猴声音.aiff       # 任务中断音效
```

## License

MIT
