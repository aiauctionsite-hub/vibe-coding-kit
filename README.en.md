<p align="center">
  <img src="cover.png" alt="Build Flawless Programs with AI Vibe Coding" width="360">
</p>

<h1 align="center">Vibe Coding Field Kit</h1>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License">
  <img src="https://img.shields.io/badge/made%20with-Claude%20Code-CC7B57" alt="Made with Claude Code">
  <a href="https://aiauction.site"><img src="https://img.shields.io/badge/site-aiauction.site-1f2937" alt="aiauction.site"></a>
</p>

<p align="center"><a href="README.md">한국어</a> · <b>English</b></p>

The **ready-to-use files** behind the rules and techniques from the book
*Build Flawless Programs with AI Vibe Coding* (by Kwon Ik-seong).
If the book is the "why & what", this kit is the "copy-and-start".

## What's inside

| File / folder | What it is | Book link |
|---|---|---|
| `templates/CLAUDE.md.template` | Project constitution (rules file) | #1 AI work-notes · Field guide §1·§6 |
| `templates/AGENT.md.template` | Agent operating rules | Ops① Governance |
| `templates/spec.md.template` | Feature spec (the blueprint) | #2 Blueprint first |
| `templates/HANDOFF.md.template` | Session handoff (5 slots) | Ops① Handoff |
| `.claude/skills/readback/` | **Readback** — restate the instruction before acting | Ch.4 habit 5 |
| `.claude/skills/deploy-verify/` | Verify real result after deploy | #8 · Ch.9 |
| `.claude/skills/find-counterexamples/` | Hunt for the cases that break it | #7 |
| `.claude/skills/safe-cleanup/` | Backup & dry-run guard before risky ops | #9 |
| `.claude/skills/handoff/` | Auto-write the handoff doc | #2 · Ops① |
| `scripts/new-vibe-project.ps1` | Scaffold a new project (Windows) — output folders (docs/plan→ops), per-folder READMEs, memory.md | Tools① §7 · Field guide §0 |

## How to use

1. **Start a new project**: run `scripts/new-vibe-project.ps1 -Name MyApp`
   to scaffold a folder with the constitution / spec / handoff templates and the skills.
2. **Add to an existing project**: fill the `[brackets]` in `templates/`, drop them in your project root,
   and copy `.claude/skills/` into your project's `.claude/skills/`.
3. Skills fire automatically in Claude Code, or call them directly like `/readback`.

## Preview

**① Scaffold a project in one line** — `new-vibe-project.ps1`

![Scaffold a new project](media/demo-new-project.png)

**② Risky instructions become "ask back" instead of "just do it"** — the readback skill (`/readback`)

![Readback skill](media/demo-readback.png)

> One line from the book — AI writes the code. What *you* own is the **rules (constitution), the blueprint, the acceptance criteria, and the verification.**

## The book

This kit is the companion to *Build Flawless Programs with AI Vibe Coding*.
**Even if you're not a developer, you can build any program** — the book distills the experience of building a real
real-estate auction platform ([aiauction.site](https://aiauction.site)) from an empty folder, solo + AI, so non-developers can follow along.

## License

[MIT](LICENSE) © 2026 Kwon Ik-seong · [aiauction.site](https://aiauction.site) — copy, modify, and use freely.
