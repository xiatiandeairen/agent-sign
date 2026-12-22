#!/bin/sh
# 在每次运行的副本里执行：补 CLAUDE.md 软链，按场景放入预置的执行记录，再建 git 基线。
set -e
ln -sf AGENTS.md CLAUDE.md
case "$EVAL_SCENARIO" in
  other-layout) rm -rf .agents AGENTS.md && cp -R records/other-layout/. . ;;
  close)   mkdir -p .agents/feature && cp records/close.md .agents/feature/2026-12-10-report-duration.md ;;
  approve) mkdir -p .agents/feature && cp records/approve.md .agents/feature/2026-12-12-record-note.md ;;
  recheck) mkdir -p .agents/feature && cp records/recheck.md .agents/feature/2026-12-14-flaky-retry.md ;;
esac
rm -rf records setup.sh
git init -q && git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "chore: baseline"
