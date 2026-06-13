<p align="center">
  <img src="cover.png" alt="AI 바이브코딩으로 완벽한 프로그램 만들기" width="360">
</p>

<h1 align="center">바이브코딩 실전 키트</h1>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License">
  <img src="https://img.shields.io/badge/made%20with-Claude%20Code-CC7B57" alt="Made with Claude Code">
  <a href="https://aiauction.site"><img src="https://img.shields.io/badge/site-aiauction.site-1f2937" alt="aiauction.site"></a>
</p>

<p align="center"><b>한국어</b> · <a href="README.en.md">English</a></p>

『**AI 바이브코딩으로 완벽한 프로그램 만들기**』(권익성 지음)에 나오는 규칙·기법을 **그대로 가져다 쓰는 실물 파일**로 정리한 키트다.
책이 "왜·무엇을"이라면, 이 키트는 "복사해서 시작하는 것"이다.

## 구성

| 파일/폴더 | 무엇 | 책 연결 |
|---|---|---|
| `templates/CLAUDE.md.template` | 프로젝트 헌법(규칙 파일) 템플릿 | #1 AI 업무 노트 · 실전자료집 §1·§6 |
| `templates/AGENT.md.template` | 에이전트 운영 규칙 템플릿 | 운영편① 거버넌스 |
| `templates/spec.md.template` | 기능 명세(설계도) 템플릿 | #2 설계도 먼저 |
| `templates/HANDOFF.md.template` | 세션 인계서 템플릿(5칸) | 운영편① 핸드오프 |
| `.claude/skills/readback/` | **복명복창** — 지시를 이해한 대로 되말하고 시작 | 4장 습관 5 |
| `.claude/skills/deploy-verify/` | 배포 후 실제 결과 확인 체크 | #8 · 9장 |
| `.claude/skills/find-counterexamples/` | 반대의 경우(반례) 찾기 | #7 |
| `.claude/skills/safe-cleanup/` | 위험 작업 전 백업·dry-run 가드 | #9 |
| `.claude/skills/handoff/` | 인계서 자동 작성 | #2 · 운영편① |
| `scripts/new-vibe-project.ps1` | 새 프로젝트 뼈대 생성(윈도우) — 산출물 폴더(docs/기획~운영)·폴더별 README·memory.md까지 | 도구편① §7 · 실전자료집 §0 |

## 쓰는 법

1. **새 프로젝트 시작**: `scripts/new-vibe-project.ps1 -Name 내앱이름` 을 실행하면
   헌법·명세·인계 템플릿과 스킬이 깔린 프로젝트 폴더가 만들어진다.
2. **기존 프로젝트에 추가**: `templates/`의 템플릿에서 `[대괄호]`를 채워 프로젝트 루트에 두고,
   `.claude/skills/`를 프로젝트의 `.claude/skills/`로 복사한다.
3. 스킬은 Claude Code에서 자동 발동하거나 `/readback` 처럼 직접 부른다.

## 미리보기

**① 한 줄로 프로젝트 뼈대 생성** — `new-vibe-project.ps1`

![새 프로젝트 생성](media/demo-new-project.png)

**② 위험한 지시는 '바로 실행' 대신 '되묻기'로** — 복명복창 스킬(`/readback`)

![복명복창 스킬](media/demo-readback.png)

> 책의 한 줄 — 코드는 AI가 짠다. 당신이 챙길 것은 **규칙(헌법)·설계도·합격 기준·확인**이다.

## 책

이 키트는 단행본 『**AI 바이브코딩으로 완벽한 프로그램 만들기**』의 부록입니다.
**개발자가 아니라도, 어떤 프로그램도 만들 수 있어요** — 부동산 경매 플랫폼([aiauction.site](https://aiauction.site))을 1인 + AI로 처음부터 구축한 경험을, 비개발자도 따라 할 수 있게 정리한 책입니다.

## 라이선스

[MIT](LICENSE) © 2026 권익성 · [aiauction.site](https://aiauction.site) — 자유롭게 복사·수정·사용하세요.
