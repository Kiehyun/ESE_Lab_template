---
name: ese-reference-notes
description: 참고문헌을 추가·정리할 때 사용. 논문 PDF를 References/에 APA7 규칙 파일명(저자_연도-제목, 70바이트 이내)으로 넣고, 같은 이름의 요약 노트(.md)를 만들고, references.bib에 BibTeX 항목을 추가·검증한다. "문헌 정리", "요약 노트 만들어줘", "bib에 추가", "참고문헌 PDF 이름 정리", "빠진 PDF 찾기" 요청에 사용.
---

# 참고문헌 노트·BibTeX 관리

## 규칙 출처
`References/README.md`(파일명 규칙·노트 내용·git 정책)를 먼저 읽는다. 노트 예시는 `References/Keeling_1960-Concentration and isotopic abundances of CO2.md`.

## 절차
1. **서지 확인**: DOI·학술지 페이지 등으로 저자·연도·제목·학술지·권호·쪽·DOI를 확인한다. 확인할 수 없는 서지 정보는 **만들어 내지 않고** "확인 필요"로 표시한다.
2. **파일명**: `제1저자성_연도-논문제목` (UTF-8 70바이트 이내, Windows 금지 문자 제거). PDF와 `.md`를 같은 이름으로 둔다.
3. **요약 노트(.md)**: 프론트매터(title, authors, year, journal, doi, citekey, tags, pdf) → 한 줄 요약 → 핵심 내용 → 인용할 문장(+쪽수) → 관련 노트 `[[…]]`.
4. **BibTeX**: 사용하는 템플릿의 `.bib`(예: `KNUE_thesis/sub/references.bib`, RISE는 `references-sn.bib`)에 항목을 추가하고, citekey를 노트 프론트매터와 같게 맞춘다. 중복 키가 없는지 확인한다.
5. **MOC**: 주제별 컬렉션 노트나 `_MOC.md`에 링크 한 줄을 추가한다.

## 도구 (저장소 루트 `code/`)
- `rename_ref_pdfs_by_bib.py` — `.bib`와 대조해 PDF 파일명 정리. **먼저 `--dry-run`** 으로 CSV 보고서만 보고, 사용자 확인 후 실제 실행.
- `download_missing_ref_pdfs.py` — 인용됐지만 PDF가 없는 문헌을 공개 출처(와 연구실 논문 검색 서버)에서 찾기. **먼저 `--dry-run`** 으로 후보만 확인.
  - 연구실 서버 비밀번호는 환경 변수 `PARKSPARKS_PASSWORD` 또는 git 제외 파일 `code/.parksparks_secret`로만 제공한다. 비밀번호를 코드·노트·worklog·대화에 쓰지 않는다. 없으면 공개 출처만 사용된다.
- 실행 위치: 원고(템플릿) 폴더에서 `python ../code/<스크립트>.py --help`. 사용법은 `JKASE_template/Readme__JKASE.md`의 "참고문헌 PDF 도구" 절. Python 환경은 conda `knue-python`(setup/environment.yml).

## 주의
- 원문 PDF는 커밋하지 않는다(저작권·용량, `.gitignore`). 요약 노트(.md)만 커밋한다.
- 유료 논문을 우회 경로로 내려받지 않는다.
