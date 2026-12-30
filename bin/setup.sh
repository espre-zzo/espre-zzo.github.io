#!/usr/bin/env bash
# 최초 1회: macOS에 Jekyll(Chirpy) 로컬 빌드 환경을 준비한다.
set -euo pipefail
cd "$(dirname "$0")/.."

info() { printf '\033[1;34m==>\033[0m %s\n' "$1"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$1"; }
die()  { printf '\033[1;31m[x]\033[0m %s\n' "$1"; exit 1; }

info "Homebrew 확인"
if ! command -v brew >/dev/null 2>&1; then
  warn "Homebrew가 없습니다. 아래를 실행한 뒤 이 스크립트를 다시 돌리세요:"
  echo '  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
  exit 1
fi
eval "$(brew shellenv)"

info "Ruby 확인 (Chirpy는 3.1 이상 필요, macOS 기본 ruby는 2.6이라 사용 불가)"
if ! command -v rbenv >/dev/null 2>&1; then
  info "rbenv 설치"
  brew install rbenv ruby-build
fi

SHELL_RC="$HOME/.zshrc"
if ! grep -q 'rbenv init' "$SHELL_RC" 2>/dev/null; then
  info "rbenv 초기화 구문을 $SHELL_RC 에 추가"
  {
    echo ''
    echo '# rbenv (jekyll blog)'
    echo 'eval "$(rbenv init - zsh)"'
  } >> "$SHELL_RC"
fi
eval "$(rbenv init - bash)" 2>/dev/null || true

RUBY_VER="$(cat .ruby-version 2>/dev/null || true)"
if [ -z "$RUBY_VER" ]; then
  # GitHub Actions와 동일한 3.3 계열 중 가장 최신 안정 버전을 고른다
  RUBY_VER="$(rbenv install --list 2>/dev/null | grep -E '^3\.3\.[0-9]+$' | tail -1)"
  [ -n "$RUBY_VER" ] || RUBY_VER="$(rbenv install --list 2>/dev/null | grep -E '^3\.[0-9]+\.[0-9]+$' | tail -1)"
  [ -n "$RUBY_VER" ] || die "설치 가능한 Ruby 버전을 찾지 못했습니다. 'brew update && brew upgrade ruby-build' 후 다시 시도하세요."
fi
if ! rbenv versions --bare | grep -qx "$RUBY_VER"; then
  info "Ruby $RUBY_VER 설치 (몇 분 걸립니다)"
  rbenv install -s "$RUBY_VER"
fi
rbenv local "$RUBY_VER"
info "이 폴더의 Ruby: $(ruby -v)"

info "bundler 설치"
gem install bundler --no-document

info "의존성 설치 (vendor/bundle)"
bundle config set --local path 'vendor/bundle'
bundle install

info "완료! 이제 'bin/serve.sh' 로 로컬 미리보기를 띄울 수 있습니다."
