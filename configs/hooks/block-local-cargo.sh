#!/bin/sh
# Claude Code PreToolUse hook: ห้ามบิ้ว Rust บนเครื่องของเอไอ (target กินดิสก์) ให้ push แล้วให้ CI บิ้ว
# อ่าน JSON จาก stdin; exit 2 = บล็อกและส่งข้อความกลับให้เอไอ
if grep -Eq '("command" *: *"|&&|;|\|)[[:space:]]*cargo([[:space:]]+\+[^[:space:]]+)?[[:space:]]+(build|b|run|r|test|t|check|c|clippy|bench|doc|install|nextest)([^a-z-]|$)'; then
  echo "ห้ามบิ้ว Rust บนเครื่องนี้: commit แล้ว push ให้ CI บิ้ว จากนั้นอ่านผลจาก CircleCI หรือ Buildkite" >&2
  exit 2
fi
exit 0
