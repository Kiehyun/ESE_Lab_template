#!/usr/bin/env bash
# ESE_Lab_template 작업 환경 점검·설치 (macOS / Linux, VS Code 기준)
#
# 옵션 없이 실행하면 설치 상태만 점검합니다(아무것도 바꾸지 않음).
#   --extensions  .vscode/extensions.json 의 권장 VS Code 확장 설치
#   --agents      AI 코딩 에이전트 CLI 설치: Claude Code(공식 설치 스크립트), Codex·Gemini CLI(npm)
#   --python      conda 환경 knue-python 생성/갱신(setup/environment.yml)
#   --skills      논문 작성 스킬(.claude/skills)을 ~/.claude/skills 에도 복사
#   --all         위 전부
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
EXT=0; AG=0; PY=0; SK=0
for a in "$@"; do
  case "$a" in
    --extensions) EXT=1 ;; --agents) AG=1 ;; --python) PY=1 ;; --skills) SK=1 ;;
    --all) EXT=1; AG=1; PY=1; SK=1 ;;
    *) echo "알 수 없는 옵션: $a"; exit 1 ;;
  esac
done

has() { command -v "$1" >/dev/null 2>&1; }
row() { if has "$2"; then echo "  [OK]   $1"; else echo "  [없음] $1  → $3"; fi; }

echo; echo "== ESE_Lab_template 환경 점검 =="
row "Git" git "https://git-scm.com"
row "VS Code (code 명령)" code "VS Code > Command Palette > 'Shell Command: Install code command in PATH'"
row "LaTeX (lualatex)" lualatex "TeX Live/MacTeX 설치 → manual/3-VSCODE_TeXLive_SETUP.md"
row "latexmk" latexmk "TeX Live에 포함"
row "conda" conda "Miniconda 설치 → manual/4-PYTHON_CONDA_VSCODE_SETUP.md"
row "Node.js (npm)" npm "https://nodejs.org"
row "Claude Code" claude "--agents 로 설치"
row "Codex CLI" codex "--agents 로 설치"
row "Gemini CLI" gemini "--agents 로 설치"
SKILLS=$(ls -1 "$ROOT/.claude/skills" 2>/dev/null | tr '\n' ' ')
echo "  [정보] 저장소 스킬: $SKILLS"
echo "         (이 폴더를 VS Code로 열고 Claude Code를 쓰면 설치 없이 자동으로 사용됩니다)"

if [ $((EXT+AG+PY+SK)) -eq 0 ]; then
  echo; echo "설치하려면 옵션을 붙여 다시 실행하세요: --extensions / --agents / --python / --skills / --all"; echo
  exit 0
fi

if [ $EXT -eq 1 ]; then
  echo; echo "== VS Code 확장 설치 =="
  if has code; then
    grep -oE '"[A-Za-z0-9-]+\.[A-Za-z0-9.-]+"' "$ROOT/.vscode/extensions.json" | tr -d '"' | while read -r id; do
      echo "  - $id"; code --install-extension "$id" --force >/dev/null
    done
  else echo "  code 명령이 없어 건너뜁니다."; fi
fi

if [ $AG -eq 1 ]; then
  echo; echo "== AI 코딩 에이전트 CLI 설치 =="
  if has claude; then echo "  Claude Code: 이미 설치됨(업데이트: claude update)"
  else echo "  Claude Code: 공식 설치 스크립트 실행"; curl -fsSL https://claude.ai/install.sh | bash; fi
  if has npm; then
    has codex  || { echo "  Codex CLI 설치";  npm install -g @openai/codex; }
    has gemini || { echo "  Gemini CLI 설치"; npm install -g @google/gemini-cli; }
  else echo "  Node.js(npm)가 없어 Codex·Gemini CLI는 건너뜁니다."; fi
  echo "  ※ 설치 후 터미널을 새로 열고, 처음 실행 시 각 서비스에 로그인하세요."
fi

if [ $PY -eq 1 ]; then
  echo; echo "== conda 환경 knue-python =="
  if has conda; then
    if conda env list | grep -qE '^\s*knue-python\s'; then conda env update -f "$ROOT/setup/environment.yml" --prune
    else conda env create -f "$ROOT/setup/environment.yml"; fi
  else echo "  conda가 없어 건너뜁니다."; fi
fi

if [ $SK -eq 1 ]; then
  echo; echo "== 논문 작성 스킬 전역 설치 (~/.claude/skills) =="
  mkdir -p "$HOME/.claude/skills"
  for d in "$ROOT"/.claude/skills/*/; do
    n=$(basename "$d"); rm -rf "$HOME/.claude/skills/$n"; cp -R "$d" "$HOME/.claude/skills/$n"; echo "  - $n"
  done
fi
echo; echo "완료."
