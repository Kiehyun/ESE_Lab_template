---
name: ese-latex-build
description: 이 저장소의 LaTeX 템플릿(KNUE_thesis, KNUE_beamer, KNUE_poster, JKASE, JKESS, RISE, TPT)을 빌드해 PDF를 만들고, 빌드 오류·경고(undefined reference, citation, overfull, 폰트, biber)를 진단·수정할 때 사용. "빌드해줘", "PDF 만들어줘", "컴파일 오류", "참고문헌이 안 나와" 요청에 사용.
---

# LaTeX 빌드·오류 진단

## 빌드 방법 (템플릿 폴더 안에서 실행)
각 템플릿에는 빌드 스크립트가 있다. **이 스크립트를 우선 사용**한다(동기화 폴더 문제·잠금·모드 처리 포함).

| 템플릿 | Windows | macOS/Linux | 엔진 |
|---|---|---|---|
| KNUE_thesis | `KNUE_thesis_main_build.cmd build` | `./KNUE_thesis_main_build.sh build` | LuaLaTeX + biber |
| KNUE_beamer | `KNUE_beamer_main_build.cmd` | `./KNUE_beamer_main_build.sh` | LuaLaTeX |
| JKASE / JKESS | `JKASE_main_build.cmd` / `JKESS_main_build.cmd` | `.sh` | LuaLaTeX |
| RISE | `RISE_main_build.cmd en\|anon\|title\|kr` | `.sh` | pdfLaTeX + BibTeX(kr은 LuaLaTeX) |
| TPT | `TPT_main_build.cmd` | `.sh` | 스크립트 주석 참고 |

- 학위논문 빌드 모드(`quick`, `submit`, `review`, `color`, `bw` 등)는 스크립트 머리말 주석과 `manual/8-KNUE_THESIS_TEMPLATE_USAGE.md`의 "로컬 빌드와 빌드 모드" 절을 따른다.
- VS Code에서는 `Ctrl+Alt+B`(LaTeX Workshop, 기본 레시피 latexmk LuaLaTeX) 또는 `터미널 > 작업 실행 > ESE: 학위논문 빌드`.
- 스크립트를 쓸 수 없으면: `latexmk -lualatex -interaction=nonstopmode -file-line-error <main>.tex`

## 오류 진단 순서
1. `.log`에서 첫 번째 `! ` 오류와 `file:line:` 위치를 찾는다(뒤따르는 오류는 연쇄인 경우가 많다).
2. 자주 나는 원인
   - `Undefined control sequence` → 오타 또는 패키지 누락
   - `Citation ... undefined` → `.bib`에 키 없음 / biber 미실행(전체 빌드 다시) / 키 오타
   - `Reference ... undefined` → `\label` 누락 또는 빌드 1회만 수행
   - 폰트 오류 → `fonts/` 폴더·TeX Live 설치 확인(manual/3)
   - `I can't write on file` / 잠금 → 동기화 폴더(Google Drive 등)가 파일을 잡고 있음. `clean` 후 재빌드
3. 고친 뒤 다시 빌드해 오류가 사라졌는지 **실제로 확인**하고 결과를 보고한다(확인하지 못했으면 그렇다고 말한다).
4. 빌드 부산물(.aux/.log 등)은 커밋하지 않는다(.gitignore).
