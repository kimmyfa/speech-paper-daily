#!/bin/bash
# 飞书通知封装：bot 私信「柯善发」（P2P）。
# 用法: notify_lark.sh YYYY-MM-DD [--force]
# 说明: 必须使用 ~/.lark-cli 配置（应用 cli_aae2b74130789bd3）。
#       2026-12-17 起改为私信：原「SSE小组」群已解散（发送报 232009 chat dissolved）。
#       如日后建新群，设 LARK_CHAT_ID=oc_xxx 即切回群发。
set -euo pipefail

DATE="${1:-}"
[ -n "$DATE" ] || { echo "用法: notify_lark.sh YYYY-MM-DD [--force]"; exit 1; }

PROJECT_DIR="${SPEECH_PAPER_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
REPORT="$PROJECT_DIR/papers/$DATE/speech_paper_$(echo "$DATE" | tr -d '-').md"
if [ ! -s "$REPORT" ]; then
  echo "[notify_lark] 错误: 产出不存在或为空 ${REPORT}，不发送通知" >&2
  exit 1
fi

LARK_CLI="${LARK_CLI:-$HOME/.config/vagent/runtime-home/lark-cli/darwin-arm64/lark-cli}"
LARK_CONFIG_DIR="${LARK_CONFIG_DIR:-$HOME/.lark-cli}"
CHAT_ID="${LARK_CHAT_ID:-}"
USER_OPEN_ID="${LARK_USER_OPEN_ID:-ou_8e21bc3c2e4f28a104e8c6b6995fa965}"
SENTINEL="$HOME/.vagent-speech/log/.notified_$(echo "$DATE" | tr -d '-')"
FORCE="${2:-}"
FORCE_BOOL=0
[ "$FORCE" = "--force" ] && FORCE_BOOL=1

# 幂等：已通知过则跳过（除非 --force）
if [ -f "$SENTINEL" ] && [ "$FORCE_BOOL" -ne 1 ]; then
  echo "[notify_lark] $DATE 已通知过（$SENTINEL 存在），跳过"
  exit 0
fi

[ -x "$LARK_CLI" ] || { echo "[notify_lark] 错误: lark-cli 不存在 $LARK_CLI"; exit 1; }
[ -f "$LARK_CONFIG_DIR/config.json" ] || { echo "[notify_lark] 错误: 配置缺失 $LARK_CONFIG_DIR/config.json"; exit 1; }

MSG=$(printf '📚 语音论文速递（%s）%s🔗 GitHub链接：https://github.com/kimmyfa/speech-paper-daily/tree/main/papers/%s' "$DATE" $'\n' "$DATE")

# 先确认身份（避免发到错误应用）
APPID=$(LARKSUITE_CLI_CONFIG_DIR="$LARK_CONFIG_DIR" "$LARK_CLI" config show 2>/dev/null | grep '"appId"' | head -1 | sed -E 's/.*"appId"[^"]*"([^"]+)".*/\1/' || true)
echo "[notify_lark] 使用应用: ${APPID:-unknown}（应为 cli_aae2b74130789bd3）"

if [ -n "$CHAT_ID" ]; then
  DEST_ARGS=(--chat-id "$CHAT_ID")
else
  DEST_ARGS=(--user-id "$USER_OPEN_ID")
fi
if LARKSUITE_CLI_CONFIG_DIR="$LARK_CONFIG_DIR" "$LARK_CLI" im +messages-send \
   "${DEST_ARGS[@]}" --msg-type text --text "$MSG" --as bot; then
  mkdir -p "$HOME/.vagent-speech/log"
  touch "$SENTINEL"
  echo "[notify_lark] 通知发送成功，哨兵已写入 $SENTINEL"
else
  echo "[notify_lark] 通知发送失败" >&2
  exit 1
fi