# AGENTS.md — ESE_Lab_template 공통 AI 지침

> 이 파일이 **모든 AI 코딩 도구(Claude Code, Codex CLI, Gemini CLI, GitHub Copilot 등)의 공통 규칙 원본**입니다.
> 규칙을 바꿀 때는 이 파일만 고치세요. `CLAUDE.md`는 이 파일을 불러오기만 하고(`@AGENTS.md`), Gemini CLI는 `.gemini/settings.json` 설정으로 이 파일을 읽습니다.

한국교원대학교 지구과학교육 연구실 LaTeX 템플릿 모음. 이 저장소 전체를 하나의 Obsidian 볼트(llmwiki)로 운영하며, 연구 계획서 → 발표 → 학위논문 → 학술지 투고까지 연구의 전 과정을 이 저장소 안에서 잇는다.

## 시작할 때 먼저 볼 것

- `_MOC.md` — 볼트 전체 지도(진입점)
- `manual/7-LLMWIKI_GUIDE.md` — 이 볼트를 사람+AI가 함께 쓰는 방법
- `manual/` 1~9번 — LaTeX 기초, 설치, Obsidian, Claude Code, 각 템플릿(KNUE_thesis 등) 사용법, VS Code·AI 에이전트 사용법
- 각 템플릿 폴더의 `Readme__*.md` — 그 템플릿의 파일 구조·빌드·작성법

## 작업 환경

- 기본 편집 환경은 **VS Code**다(LaTeX Workshop으로 빌드, AI 에이전트는 통합 터미널 또는 확장 패널). 설정은 `.vscode/`(권장 확장·빌드 레시피·작업), 설치·점검은 `setup/setup.ps1`(Windows)·`setup/setup.sh`(macOS/Linux). 안내: `manual/9-VSCODE_AI_AGENT_GUIDE.md`.
- Obsidian은 노트 탐색(그래프·백링크)용 선택 도구다. VS Code에서는 Foam 확장이 `[[위키링크]]`를 처리한다.

## 논문 작성 스킬

`.claude/skills/<이름>/SKILL.md`에 논문 작업 절차가 있다. **요청이 아래 작업에 해당하면 먼저 해당 SKILL.md를 읽고 그 절차를 따른다.**
Claude Code는 이 폴더의 스킬을 자동으로 불러온다. Codex·Gemini 등 다른 도구도 같은 파일을 직접 읽어 따른다.

| 스킬 | 언제 |
|---|---|
| `ese-thesis-writing` | 학위논문(KNUE_thesis) 장·초록·표지·표/그림·인용 작성과 수정 |
| `ese-latex-build` | 템플릿 빌드, 빌드 오류·경고 진단 |
| `ese-reference-notes` | 참고문헌 PDF·요약 노트·BibTeX 추가와 정리 |
| `ese-journal-submission` | JKASE·JKESS·RISE·TPT 투고 원고 변환, 투고 규정 점검 |
| `ese-manuscript-review` | 투고·심사 전 자체 심사 보고서 |
| `ese-worklog` | 작업 종료 시 worklog 작성 |

## 작업 기록 (필수)

**모든 작업은 `worklog/`에 기록한다.** 코드 수정, 문서 편집, 빌드, 파일 이동/정리 등 상태를 바꾼 작업은 예외 없이 남긴다. 형식과 필수 항목(사용한 AI 신원 등)은 `worklog/README.md`를 따른다.

### 파일명

```
worklog/YYYY-MM-DD_HH-mm.md
```

같은 날 여러 세션이면 시각으로 구분한다. 같은 세션에서 이어지는 작업은 새 파일을 만들지 말고 그 세션 파일 끝에 이어 쓴다.

### 형식

프론트매터에 인공지능(에이전트)·회사·모델을 적는다. 각 도구는 **자기 자신의 실제 회사·모델**을 적고, 모델 ID를 모르면 추측하지 말고 "확인 불가"라고 적는다. 본문은 "요청사항 → 실행사항" 표로 정리하고, 필요하면 상세 기록·남은 작업(follow-up)을 덧붙인다. 정확한 템플릿은 `worklog/README.md` 참고.

## 개인정보 주의

이 저장소는 연구실 구성원 여러 명이 템플릿으로 내려받아 쓰는 **공개 GitHub 저장소**다. 실명, 개인 이메일, 로컬 PC 경로처럼 특정인을 식별할 수 있는 정보를 예시·노트·코드 출력에 남기지 않는다. (참고문헌 인용의 실제 저자명처럼 원래부터 공개된 정보는 예외.) 노트북(.ipynb) 출력 셀에 로컬 경로가 그대로 찍히지 않는지 특히 주의한다.

## 언어

- 답변·worklog 모두 한국어. 나중에 알아보기 쉽게 자세하게 작성.
- 기술 용어와 코드 식별자는 원형 유지.
