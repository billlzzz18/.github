#!/bin/sh
# ชี้ไฟล์ตั้งค่ากลางของเอไอทุกเจ้ามาที่ AGENTS.md ของ repo นี้ รันซ้ำได้ ไม่ทับของเดิม
# ใช้: sh scripts/link-agent-rules.sh
set -eu
rules="$(cd "$(dirname "$0")/.." && pwd)/AGENTS.md"

link() {
  mkdir -p "$(dirname "$1")"
  if [ ! -e "$1" ] && [ ! -L "$1" ]; then
    ln -s "$rules" "$1"
  elif ! [ "$1" -ef "$rules" ] && ! grep -qF "$rules" "$1"; then
    printf '\nอ่านและทำตาม %s ก่อนเริ่มงานทุกครั้ง\n' "$rules" >> "$1"
  fi
  echo "ok  $1"
}

link "$HOME/.claude/CLAUDE.md"
link "${CODEX_HOME:-$HOME/.codex}/AGENTS.md"
link "$HOME/.gemini/GEMINI.md"

# Hermes ไม่มี AGENTS.md กลาง โหลดแค่ SOUL.md (บุคลิก) จึงเติมบรรทัดชี้ ไม่ทำเป็นลิงก์
soul="${HERMES_HOME:-$HOME/.hermes}/SOUL.md"
if [ -f "$soul" ]; then link "$soul"; fi
