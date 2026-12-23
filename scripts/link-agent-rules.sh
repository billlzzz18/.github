#!/bin/sh
# ชี้ไฟล์ตั้งค่ากลางของเอไอทุกเจ้ามาที่ AGENTS.md ของ repo นี้ รันซ้ำได้ ไม่ทับของเดิม
# ใช้: sh scripts/link-agent-rules.sh
set -eu
rules="$(cd "$(dirname "$0")/.." && pwd)/AGENTS.md"

[ -e "$HOME/.agent-rules" ] || ln -s "$(dirname "$rules")" "$HOME/.agent-rules"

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

# คำสั่ง /issue /triage /wrap /slot /ui ของ Claude Code (ไม่ทับคำสั่งชื่อเดียวกันที่มีอยู่)
mkdir -p "$HOME/.claude/commands"
for f in "$(dirname "$rules")"/commands/*.md; do
  to="$HOME/.claude/commands/$(basename "$f")"
  [ -e "$to" ] || [ -L "$to" ] || ln -s "$f" "$to"
done

# Hermes ไม่มี AGENTS.md กลาง โหลดแค่ SOUL.md (บุคลิก) จึงเติมบรรทัดชี้ ไม่ทำเป็นลิงก์
soul="${HERMES_HOME:-$HOME/.hermes}/SOUL.md"
if [ -f "$soul" ]; then link "$soul"; fi
