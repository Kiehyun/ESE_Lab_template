# 9. VS Code 하나로 논문 쓰기 — AI 코딩 에이전트·스킬·llmwiki 사용법

이 저장소는 **VS Code를 기본 작업 환경**으로 씁니다. LaTeX 원고 편집과 빌드, 문헌 노트, Python 분석, AI 에이전트(Claude Code·Codex·Gemini) 사용을 모두 VS Code 한 창에서 합니다. Obsidian은 노트를 그래프로 둘러보고 싶을 때 함께 여는 선택 도구입니다.

이 문서는 "처음 내려받은 뒤 무엇을 하면 되는가"를 순서대로 안내합니다. 세부 설치는 기존 매뉴얼을 따릅니다.

- LaTeX: [3-VSCODE_TeXLive_SETUP.md](3-VSCODE_TeXLive_SETUP.md)
- Python: [4-PYTHON_CONDA_VSCODE_SETUP.md](4-PYTHON_CONDA_VSCODE_SETUP.md)
- Claude Code: [6-CLAUDE_CODE_SETUP.md](6-CLAUDE_CODE_SETUP.md)

---

## 0. 한눈에 보기

```text
① 저장소 내려받기(git clone)  →  ② VS Code로 폴더 열기  →  ③ 권장 확장 설치
→  ④ 환경 점검·설치(setup)  →  ⑤ AI 에이전트 로그인  →  ⑥ 스킬로 논문 작업  →  ⑦ worklog
```

## 1. 저장소 내려받기

```powershell
git clone https://github.com/Kiehyun/ESE_Lab_template.git
```

- 연구실 템플릿 원본을 그대로 고치지 말고, 내려받은 폴더를 **자기 연구용 작업 폴더**로 씁니다.
- 폴더를 Google Drive·OneDrive 같은 동기화 폴더에 두어도 되지만, 빌드 스크립트가 중간 파일을 동기화 폴더 밖에서 만드는 이유는 [8-KNUE_THESIS_TEMPLATE_USAGE.md](8-KNUE_THESIS_TEMPLATE_USAGE.md)의 "빌드 폴더가 동기화 폴더 밖에 있는 이유"를 참고하세요.

## 2. VS Code로 폴더 열기

`File > Open Folder…`로 **저장소 최상위 폴더**를 엽니다(하위 템플릿 폴더가 아니라). 그래야 아래 설정·스킬·AI 지침이 모두 적용됩니다.

| 이 저장소가 VS Code에 주는 것 | 파일 |
|---|---|
| 권장 확장 목록 | `.vscode/extensions.json` |
| LaTeX 빌드 레시피(LuaLaTeX·pdfLaTeX), 빌드 부산물 숨기기, 위키링크 설정 | `.vscode/settings.json` |
| 작업 메뉴(환경 점검·설치, 학위논문 빌드) | `.vscode/tasks.json` |
| AI 공통 지침 | `AGENTS.md` (Claude Code는 `CLAUDE.md`를 통해, Gemini CLI는 `.gemini/settings.json`을 통해 같은 파일을 읽음) |
| 논문 작성 스킬 | `.claude/skills/` |

## 3. 권장 확장 설치

폴더를 열면 오른쪽 아래에 **"이 저장소에 권장되는 확장을 설치하시겠습니까?"** 알림이 뜹니다. `모두 설치`를 누르면 됩니다. 알림을 놓쳤다면 다음 중 하나를 씁니다.

- `Ctrl+Shift+P` → `Extensions: Show Recommended Extensions`
- `터미널 > 작업 실행(Run Task)` → **ESE: 환경 설치(VS Code 확장)**

| 확장 | 용도 |
|---|---|
| LaTeX Workshop | `.tex` 편집, `Ctrl+Alt+B` 빌드, PDF 미리보기·SyncTeX |
| Claude Code | Anthropic의 AI 코딩 에이전트(사이드 패널) |
| Codex (openai.chatgpt) | OpenAI의 AI 코딩 에이전트 |
| Gemini CLI Companion | Gemini CLI와 편집기 연결 |
| Python · Jupyter | 데이터 분석, 노트북 |
| Foam | `[[위키링크]]` 자동완성·이동·백링크(Obsidian 없이 볼트 탐색) |
| markdownlint | 마크다운 노트 형식 점검 |

## 4. 환경 점검·설치 (setup 스크립트)

`터미널 > 작업 실행(Run Task)`에서 고릅니다.

| 작업 | 하는 일 |
|---|---|
| **ESE: 환경 점검** | Git·LaTeX·conda·Node.js·AI CLI가 설치되어 있는지 **확인만** 합니다(아무것도 바꾸지 않음) |
| **ESE: 환경 설치(VS Code 확장)** | 권장 확장 설치 |
| **ESE: 환경 설치(전체)** | 확장 + AI 에이전트 CLI(Claude Code·Codex·Gemini) + conda 환경 `knue-python` + 스킬 전역 설치 |

터미널에서 직접 실행해도 됩니다.

```powershell
# Windows (PowerShell)
powershell -ExecutionPolicy Bypass -File setup/setup.ps1            # 점검만
powershell -ExecutionPolicy Bypass -File setup/setup.ps1 -Agents    # 선택 설치: -Extensions -Agents -Python -Skills -All
```

```bash
# macOS / Linux
bash setup/setup.sh            # 점검만
bash setup/setup.sh --all
```

- **TeX Live·Git·Miniconda·Node.js 자체는 스크립트가 설치하지 않습니다.** 점검 결과에 `[없음]`으로 나오면 안내된 매뉴얼을 따라 먼저 설치하세요.
- Codex CLI·Gemini CLI는 Node.js(npm)가 있어야 설치됩니다. Claude Code는 공식 설치 스크립트를 사용하므로 Node.js가 필요 없습니다.
- 설치 후에는 **VS Code를 다시 열어야** 새 명령이 인식됩니다.

## 5. AI 코딩 에이전트 쓰기

세 도구 모두 VS Code 통합 터미널(`Ctrl+``)에서 명령으로 실행하거나, 확장 패널에서 채팅으로 씁니다. 처음 실행할 때 각 서비스 계정으로 로그인합니다.

| 도구 | 터미널 명령 | 로그인 | 이 저장소 규칙을 읽는 방식 |
|---|---|---|---|
| Claude Code | `claude` | Claude 구독 또는 API 키 | `CLAUDE.md` → `@AGENTS.md`, 스킬은 `.claude/skills/` 자동 로드 |
| Codex CLI | `codex` | ChatGPT 계정 또는 API 키 | `AGENTS.md` 자동 로드 |
| Gemini CLI | `gemini` | Google 계정 또는 API 키 | `.gemini/settings.json`이 `AGENTS.md`를 읽도록 설정됨 |
| GitHub Copilot Chat | (확장 패널) | GitHub 계정 | `AGENTS.md` 지원 |

어떤 도구를 쓰든 **같은 규칙(AGENTS.md)** 을 따릅니다. 규칙을 바꾸려면 `AGENTS.md` 한 파일만 고치세요.

### 요청 예시

```text
KNUE_thesis 3장 연구방법에 설문 도구 신뢰도(Cronbach's α) 서술을 추가해줘. 값은 0.87이야.
학위논문 빌드해서 오류 있으면 고쳐줘.
References에 이 DOI 논문 요약 노트 만들고 references.bib에 추가해줘: 10.xxxx/xxxx
학위논문 2~4장을 JKASE 투고용으로 옮기고 투고 규정 점검표 만들어줘.
투고 전에 심사 규정 기준으로 자체 심사해줘.
오늘 작업 worklog에 남겨줘.
```

## 6. 논문 작성 스킬

스킬은 "이런 작업은 이 순서로, 이 파일을 보고 하라"는 **작업 절차서**입니다. 저장소에 들어 있어 따로 설치하지 않아도 됩니다.

- **Claude Code**: 이 폴더를 열면 `.claude/skills/`의 스킬이 자동으로 등록되고, 요청 내용에 맞는 스킬이 자동으로 쓰입니다. `/스킬이름`으로 직접 부를 수도 있습니다(예: `/ese-latex-build`).
- **Codex·Gemini 등**: `AGENTS.md`의 스킬 표를 보고 해당 `SKILL.md`를 읽어 따릅니다. 확실히 하려면 "ese-thesis-writing 스킬 절차대로 해줘"처럼 이름을 말해 주세요.
- **다른 폴더에서도 쓰려면**: `setup … -Skills`(또는 `--skills`)로 `~/.claude/skills`에 복사합니다. 저장소를 `git pull`로 갱신한 뒤 다시 실행하면 최신본으로 바뀝니다.

| 스킬 | 언제 쓰나 |
|---|---|
| `ese-thesis-writing` | 학위논문 장·초록·표지·표/그림·인용 작성과 수정 |
| `ese-latex-build` | 빌드, 빌드 오류·경고 진단 |
| `ese-reference-notes` | 참고문헌 PDF 이름 규칙, 요약 노트, BibTeX 추가·검증 |
| `ese-journal-submission` | JKASE·JKESS·RISE·TPT 투고 원고 변환, 투고 규정 점검 |
| `ese-manuscript-review` | 심사 규정 기준 자체 심사 보고서 |
| `ese-worklog` | AI 작업 일지 작성 |

스킬을 고치거나 새로 만들 때는 `.claude/skills/<이름>/SKILL.md` 하나를 만들고, 맨 위 `description`에 "언제 쓰는지"를 구체적으로 적은 뒤 `AGENTS.md` 스킬 표에 한 줄을 추가합니다.

## 7. llmwiki — 사람과 AI가 같은 노트를 쓰는 법

자세한 내용은 [7-LLMWIKI_GUIDE.md](7-LLMWIKI_GUIDE.md)에 있습니다. VS Code에서 쓸 때의 요령만 정리합니다.

- **진입점**: `_MOC.md`(지도), `README.md`, `AGENTS.md`(규칙), `worklog/`(AI의 기억), `References/*.md`(문헌 노트).
- **위키링크**: Foam 확장이 있으면 `[[`를 입력할 때 노트 이름이 자동완성되고, `Ctrl+클릭`으로 이동합니다. AI에게도 `[[노트 이름]]`으로 짚어 주면 정확히 찾습니다.
- **새 세션 시작**: "worklog 최근 기록 읽고 이어서 해줘"라고 하면 지난 작업을 이어받습니다.
- **노트를 추가하면** `_MOC.md`에 링크 한 줄을 다는 습관을 들이세요.

## 8. 안전하게 쓰기

- AI는 실제 파일을 고치고 명령을 실행합니다. 중요한 작업 전에는 **git 커밋**을 해 두고, 변경 내용(diff)을 확인한 뒤 받아들이세요.
- AI가 제시한 문헌·수치는 **반드시 원문으로 확인**합니다. 존재하지 않는 문헌을 인용하지 않도록 `ese-reference-notes` 절차를 따르세요.
- 이 저장소를 공개 GitHub에 올린다면 실명·이메일·비밀번호·로컬 경로가 노트나 worklog에 들어가지 않았는지 확인하세요.
- 학위논문·투고 원고에 생성형 AI를 쓴 사실은 `worklog/`로 남겨, 학교·학회의 AI 사용 명시 요구에 대비합니다.
