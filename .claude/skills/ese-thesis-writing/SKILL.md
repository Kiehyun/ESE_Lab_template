---
name: ese-thesis-writing
description: KNUE 학위논문 템플릿(KNUE_thesis/)으로 석사·박사 학위논문의 장(서론·이론적 배경·연구 방법·결과·결론), 초록, 표지 정보, 표·그림·인용을 작성하거나 고칠 때 사용. "학위논문 써줘/고쳐줘", "3장 연구방법 정리", "초록 작성", "석사/박사 전환", "표/그림 넣기" 요청에 사용.
---

# KNUE 학위논문 작성 (KNUE_thesis)

## 먼저 읽을 것 (작업 전에 반드시 확인)
1. `KNUE_thesis/Readme__KNUEthesis.md` — 장별로 무엇을 써야 하는지(과학교육 논문 작성법), 인용·표·그림 서술 원칙, 완성도 점검표
2. `manual/8-KNUE_THESIS_TEMPLATE_USAGE.md` — 파일 구조, 석사·박사 전환, 한/영 전환, 인용·표·그림·수식 LaTeX 명령, 빌드 모드, 심사위원별 수정 표시
3. 수정할 장 파일의 짝 노트 `KNUE_thesis/sub/<파일>__KNUEthesis.md`(있으면)

## 파일 위치
| 내용 | 파일 |
|---|---|
| 조립(메인) | `KNUE_thesis/KNUE_thesis_main.tex` |
| 논문 정보(제목·저자·지도교수·학위 구분) | `KNUE_thesis/sub/0-preamble.tex` |
| 1~5장 | `KNUE_thesis/sub/1-Introduction.tex` … `5-Conclusions.tex` |
| 국문/영문 초록 | `sub/abstractKor.tex`, `sub/abstractEng.tex` |
| 참고문헌 DB | `KNUE_thesis/sub/references.bib` (biblatex + biber) |
| 그림 | `KNUE_thesis/images/` |

## 작업 원칙
- 장 파일은 `\include`/`\input`으로 조립된다. 파일명을 바꾸거나 새 장을 만들면 메인 파일의 포함 명령도 함께 고친다.
- 인용은 `references.bib`에 실제로 있는 키만 쓴다. 없는 문헌은 **지어내지 말고** `ese-reference-notes` 스킬로 서지 확인 후 추가한다. 생성형 AI가 제시한 문헌은 Readme의 "생성형 AI가 알려준 문헌 검증" 절대로 확인한다.
- 표·그림은 본문에서 먼저 언급하고(`\ref`), 캡션·출처 형식은 Readme의 "표와 그림 서술 원칙"을 따른다.
- 사용자의 연구 내용·데이터를 추측해 채우지 않는다. 비어 있는 부분은 `% TODO:` 주석으로 남기고 사용자에게 묻는다.
- 문장 다듬기 요청이면 의미를 바꾸지 말고, 바꾼 이유를 짧게 알려 준다.

## 마무리
1. `ese-latex-build` 스킬로 빌드해 오류·경고(정의되지 않은 참조·인용)를 확인한다.
2. `ese-worklog` 스킬로 작업 기록을 남긴다(생성형 AI 사용 명시 근거).
