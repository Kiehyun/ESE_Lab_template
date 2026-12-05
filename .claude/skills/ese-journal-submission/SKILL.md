---
name: ese-journal-submission
description: 학위논문이나 원고를 학술지 투고용으로 옮기거나 투고 규정에 맞출 때 사용. 국내(JKASE 한국과학교육학회지, JKESS 한국지구과학회지)·해외(RISE Research in Science Education, TPT The Physics Teacher) 템플릿으로 변환, 분량·초록·참고문헌 형식·익명본 점검. "학회지 투고", "JKASE로 옮겨줘", "투고 규정 확인", "익명 심사본" 요청에 사용.
---

# 학술지 투고 원고 준비

## 템플릿과 규정 문서
| 학술지 | 폴더 | 규정 문서 |
|---|---|---|
| 한국과학교육학회지(JKASE) | `JKASE_template/` | `Documents/과학교육학회지_투고규정.md`, `과학교육학회지_심사규정.md` |
| 한국지구과학회지(JKESS) | `JKESS_template/` | `Documents/투고규정-지구과학회지.md` |
| Research in Science Education | `RISE_template/` | `Documents/RISE_투고규정_submission-guidelines.md` |
| The Physics Teacher | `TPT_template/` | `Documents/How_to_Submit_TPT.md` |

각 폴더의 `Readme__*.md`에 파일 구조·빌드·편집 요령이 있다. 작업 전에 해당 Readme와 규정 문서를 읽는다.

## 절차
1. **작업 폴더 만들기**: 템플릿 폴더를 통째로 복사해 논문별 폴더로 쓴다(원본 템플릿은 수정하지 않는다).
2. **내용 옮기기**: 학위논문의 장을 학술지 구조(서론-이론-방법-결과-논의/결론)로 재구성하고, 규정의 분량·초록 길이·키워드 수·참고문헌 형식에 맞춘다. 줄인 내용은 사용자에게 목록으로 알린다.
3. **참고문헌**: 학술지 형식(JKASE/JKESS: APA 계열, RISE: `sn-apacite.bst`+natbib, BibTeX)에 맞춰 `.bib`를 옮기고, 본문에 인용된 항목만 남았는지 확인한다.
4. **투고본 종류**: 심사용 익명본(저자 정보 제거), 최종본 등 빌드 모드는 각 빌드 스크립트 주석을 따른다(예: RISE `anon`, `title`).
5. **점검표**: 규정 문서의 항목을 체크리스트로 만들어 충족/미충족을 보고한다. 이어서 `ese-manuscript-review` 스킬로 자체 심사를 권한다.
6. `ese-latex-build`로 빌드 확인 → `ese-worklog`로 기록.
