#!/usr/bin/env bash
# 로컬 미리보기 서버 (http://127.0.0.1:4000) — 저장하면 자동 새로고침
set -euo pipefail
cd "$(dirname "$0")/.."

command -v rbenv >/dev/null 2>&1 && eval "$(rbenv init - bash)"

if ! command -v bundle >/dev/null 2>&1; then
  echo "[x] bundler가 없습니다. 먼저 bin/setup.sh 를 실행하세요."; exit 1
fi

DRAFTS=""
if [ "${1:-}" = "--drafts" ] || [ "${1:-}" = "-d" ]; then
  DRAFTS="--drafts --unpublished --future"
  echo "==> 초안(_drafts)과 미래 날짜 글까지 포함해서 띄웁니다."
fi

echo "==> http://127.0.0.1:4000 (종료: Ctrl+C)"
(sleep 6 && open http://127.0.0.1:4000 >/dev/null 2>&1) &
exec bundle exec jekyll serve -l -H 127.0.0.1 -P 4000 $DRAFTS
