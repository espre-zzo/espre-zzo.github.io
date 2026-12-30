# 블로그 관리 스크립트

`~/Documents/blog` 에서 터미널을 열고 아래 명령을 씁니다.
사이트: <https://esprezzo.kro.kr> · 테마: Chirpy 7.4 · 배포: GitHub Actions

## 0. 최초 1회만

```bash
bin/setup.sh
```

Homebrew → rbenv → Ruby 3.3 → bundler → `bundle install` 까지 알아서 합니다.
(macOS 기본 Ruby는 2.6이라 Chirpy가 안 돌아갑니다. 그래서 rbenv로 따로 깝니다.)
끝나면 터미널을 새로 열어주세요.

## 1. 새 글 쓰기

```bash
bin/new-post.sh "Ribosome profiling notes"              # slug 자동
bin/new-post.sh "리보솜 프로파일링 정리" ribo-notes      # 한글 제목은 slug을 직접
bin/new-post.sh -d "아직 공개 전" wip-post              # _drafts 에 초안으로
bin/new-post.sh -p "Ribo-seq paper notes" ribo-paper-1  # 논문 요약 ([Study, Paper Summary])
bin/new-post.sh -t "삿포로 여행 (1)" sapporo-travel-1   # 여행 기록 ([Travel, Sapporo travel])
```

`_posts/YYYY-MM-DD-slug.md` 가 생기고 front matter가 채워집니다.
`categories`(대분류, 소분류)와 `tags`만 고쳐 쓰면 됩니다.

## 2. 로컬에서 확인

```bash
bin/serve.sh          # http://127.0.0.1:4000 자동 오픈, 저장하면 새로고침
bin/serve.sh -d       # 초안·예약(미래 날짜) 글까지 같이 보기
```

Ctrl+C 로 종료.

## 3. 배포

```bash
bin/publish.sh "Add ribosome profiling notes"
```

변경 목록을 보여주고 확인받은 뒤 커밋·푸시합니다.
푸시되면 GitHub Actions가 빌드해서 1~2분 안에 사이트에 반영됩니다.
진행 상황: <https://github.com/espre-zzo/espre-zzo.github.io/actions>

## 참고

- 예약 발행: front matter의 `date`를 미래로 두면 그날 이후 빌드에 공개됩니다.
  워크플로가 매일 05:00 UTC(14:00 KST)에 자동 재빌드하도록 되어 있습니다.
- 자주 쓰는 categories: `[Programming, Ubuntu Server]`, `[Programming, Terminal]`,
  `[Study, ribosome_profiling]`, `[Study, Paper Summary]`, `[Study, github_blog]`, `[Travel, Sapporo travel]`
- Chirpy 테마는 해당 카테고리를 가진 첫 포스트가 발행되면 `/categories/` 목록에 자동으로 폴더를 생성합니다.
