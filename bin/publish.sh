#!/usr/bin/env bash
# 커밋 + 푸시 → GitHub Actions가 자동 빌드/배포 (https://esprezzo.kro.kr)
#   bin/publish.sh "커밋 메시지"
set -euo pipefail
cd "$(dirname "$0")/.."

MSG="${1:-}"
if [ -z "$MSG" ]; then
  CHANGED="$(git status --porcelain | awk '{print $NF}' | head -3 | tr '\n' ' ')"
  MSG="Update: ${CHANGED:-content}"
fi

if [ -z "$(git status --porcelain)" ]; then
  echo "==> 변경사항이 없습니다."; exit 0
fi

echo "==> 변경사항"
git status --short
echo
read -r -p "커밋 & 푸시할까요? [y/N] " ans
case "$ans" in [yY]*) ;; *) echo "취소됨"; exit 0;; esac

git add -A
git commit -m "$MSG"
git push origin main

echo
echo "==> 푸시 완료. 배포 진행 상황:"
echo "    https://github.com/espre-zzo/espre-zzo.github.io/actions"
echo "    보통 1~2분 뒤 https://esprezzo.kro.kr 에 반영됩니다."
