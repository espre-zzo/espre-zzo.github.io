#!/usr/bin/env bash
# 새 글 생성:  bin/new-post.sh [-d] [-p|-t] "글 제목" [slug]
#   - slug을 안 주면 제목에서 영문/숫자만 뽑아 만든다 (한글 제목이면 slug을 직접 주는 게 좋다)
#   - -d / --draft  : _drafts 에 초안으로 생성
#   - -p / --paper  : 논문 요약 템플릿 ([Study, Paper Summary])
#   - -t / --travel : 여행 기록 템플릿 ([Travel, Sapporo travel])
set -euo pipefail
cd "$(dirname "$0")/.."

DRAFT=false
KIND="default"
while [ $# -gt 0 ]; do
  case "$1" in
    -d|--draft)  DRAFT=true; shift ;;
    -p|--paper)  KIND="paper"; shift ;;
    -t|--travel) KIND="travel"; shift ;;
    --)          shift; break ;;
    -*)          echo "[x] 알 수 없는 옵션: $1"; echo 'Usage: bin/new-post.sh [-d] [-p|-t] "글 제목" [slug]'; exit 1 ;;
    *)           break ;;
  esac
done

TITLE="${1:-}"
[ -n "$TITLE" ] || { echo 'Usage: bin/new-post.sh [-d] [-p|-t] "글 제목" [slug]'; exit 1; }

SLUG="${2:-}"
if [ -z "$SLUG" ]; then
  SLUG="$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]\+/-/g; s/^-//; s/-$//')"
fi
if [ -z "$SLUG" ]; then
  echo "[x] 제목에 영문이 없어 slug을 만들 수 없습니다. 두 번째 인자로 slug을 직접 주세요."
  echo '    예) bin/new-post.sh "리보솜 프로파일링 정리" ribosome-profiling-notes'
  exit 1
fi

DATE="$(TZ=Asia/Seoul date +%Y-%m-%d)"
STAMP="$(TZ=Asia/Seoul date '+%Y-%m-%d %H:%M:%S %z')"

if $DRAFT; then
  mkdir -p _drafts
  FILE="_drafts/${SLUG}.md"
else
  FILE="_posts/${DATE}-${SLUG}.md"
fi
[ -e "$FILE" ] && { echo "[x] 이미 있는 파일입니다: $FILE"; exit 1; }

case "$KIND" in
  paper)
    cat > "$FILE" <<POST
---
title: "$TITLE"
date: $STAMP
categories: [Study, Paper Summary]
tags: [paper]
---

## Paper Info

- **Title**: 
- **Journal / Year**: 
- **DOI / Link**: 

## Key Takeaways

- 

## Relevance to My Project & Notes

- 
POST
    ;;
  travel)
    cat > "$FILE" <<POST
---
title: "$TITLE"
date: $STAMP
categories: [Travel, Sapporo travel]
# 다른 여행지 시리즈 작성 시 소분류만 변경 (예: [Travel, Jeju travel])
tags: [travel]
---

## Overview

POST
    ;;
  *)
    cat > "$FILE" <<POST
---
title: "$TITLE"
date: $STAMP
categories: [대분류, 소분류]
tags: []
---

## Overview

POST
    ;;
esac

echo "생성됨: $FILE"
echo
echo "자주 쓰는 categories:"
echo "  [Programming, Ubuntu Server]   [Programming, Terminal]"
echo "  [Study, ribosome_profiling]    [Study, Paper Summary]"
echo "  [Study, github_blog]           [Travel, Sapporo travel]"
