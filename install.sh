#!/bin/bash
# Claude Code 通知音效安装脚本
# 使用方法: chmod +x install.sh && ./install.sh

set -e

SOUND_DIR="$HOME/.claude/sounds"
SETTINGS_FILE="$HOME/.claude/settings.json"

echo "🔊 Claude Code 通知音效安装"
echo "================================"

# 1. 创建音效目录
mkdir -p "$SOUND_DIR"

# 2. 复制音效文件
echo "📁 复制音效文件到 $SOUND_DIR ..."
cp sounds/*.aiff "$SOUND_DIR/"
echo "   已复制: $(ls sounds/*.aiff | xargs -n1 basename | tr '\n' ' ')"

# 3. 合并 hooks 配置到 settings.json
echo ""
echo "⚙️  合并 hooks 配置到 $SETTINGS_FILE ..."

if [ ! -f "$SETTINGS_FILE" ]; then
  echo "   创建新的 settings.json ..."
  echo '{}' > "$SETTINGS_FILE"
fi

# 使用 python3 合并 JSON（保留已有配置）
python3 -c "
import json, sys

# 读取模板
with open('settings-template.json') as f:
    template = json.load(f)

# 读取现有配置
with open('$SETTINGS_FILE') as f:
    settings = json.load(f)

# 合并 hooks
if 'hooks' not in settings:
    settings['hooks'] = {}
for key, value in template.get('hooks', {}).items():
    settings['hooks'][key] = value

# 写回
with open('$SETTINGS_FILE', 'w') as f:
    json.dump(settings, f, indent=2, ensure_ascii=False)

print('   hooks 配置已合并')
"

echo ""
echo "✅ 安装完成！"
echo ""
echo "音效说明:"
echo "  🔔 任务完成 → 打字机声"
echo "  🗡️ 需要关注 / 权限请求 → 拔刀声"
echo "  🧨 任务中断/出错 → 窜天猴声"
echo ""
echo "⚠️  注意: 系统通知需要安装 terminal-notifier:"
echo "   brew install terminal-notifier"
