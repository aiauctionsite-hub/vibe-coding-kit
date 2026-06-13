# new-vibe-project.ps1 — 바이브코딩 프로젝트 뼈대 생성 (책: 도구편① §7 · 실전자료집 §0)
# 사용법:  .\new-vibe-project.ps1 -Name my-app
# 만드는 것: 헌법(CLAUDE.md)·에이전트 규칙(AGENT.md)·memory.md·산출물 폴더(docs/기획~운영)·스킬 5종

param(
    [Parameter(Mandatory = $true)]
    [string]$Name
)

$ErrorActionPreference = 'Stop'

# 키트 루트 = 이 스크립트의 부모 폴더
$kit = Split-Path -Parent $PSScriptRoot
$dest = Join-Path (Get-Location) $Name

if (Test-Path $dest) {
    Write-Host "[중단] 폴더가 이미 있습니다: $dest" -ForegroundColor Red
    exit 1
}

# 1) 폴더 구조 — 산출물 사슬(자료조사→기획서→설계서→UI→코드→테스트)이 그대로 폴더가 된다
$dirs = @(
    'docs\기획', 'docs\설계', 'docs\디자인', 'docs\테스트', 'docs\운영',
    'app', 'db', '.claude\skills', '.claude\commands'
)
New-Item -ItemType Directory -Path $dest | Out-Null
foreach ($d in $dirs) {
    New-Item -ItemType Directory -Path (Join-Path $dest $d) -Force | Out-Null
}

# 2) 폴더마다 README(안내판) — 무엇을 넣고, 파일명 규칙은 뭐고, 무엇부터 읽는지
$readmes = @{
    'docs\README.md'        = @('# docs — 산출물이 사는 곳', '', '기획(왜) → 설계(무엇을 어떻게) → 디자인(화면) → 테스트(합격 기준·결과) → 운영(인계·배포 기록) 순서로 이어진다.', '처음 왔다면: 기획/README.md 부터.')
    'docs\기획\README.md'   = @('# 기획 — 왜 만드는가', '', '자료조사와 기획서를 둔다. 모든 기능은 여기서 시작한다.')
    'docs\설계\README.md'   = @('# 설계 — 무엇을 어떻게', '', '기능별 명세를 spec-기능이름.md 로 둔다. 정상 흐름·실패 처리·엣지 케이스 필수. (#2)')
    'docs\디자인\README.md' = @('# 디자인 — 화면', '', 'UI 스케치·화면 흐름·디자인 결정을 둔다. 설계서와 짝을 이룬다.')
    'docs\테스트\README.md' = @('# 테스트 — 합격 기준과 결과', '', '기능별 합격 기준과 테스트 결과 기록을 둔다. (#4)')
    'docs\운영\README.md'   = @('# 운영 — 인계와 배포 기록', '', '인계서는 날짜-업무명-HANDOFF.md 로 만든다. (예: 2026-06-15-결제-HANDOFF.md)', '가장 최근 날짜의 인계서가 다음 세션의 출발점이다.')
}
foreach ($k in $readmes.Keys) {
    Set-Content -Path (Join-Path $dest $k) -Encoding UTF8 -Value $readmes[$k]
}

# 3) 템플릿 복사 (CLAUDE.md / AGENT.md는 바로 쓰는 이름으로)
Copy-Item (Join-Path $kit 'templates\CLAUDE.md.template')  (Join-Path $dest 'CLAUDE.md')
Copy-Item (Join-Path $kit 'templates\AGENT.md.template')   (Join-Path $dest 'AGENT.md')
Copy-Item (Join-Path $kit 'templates\spec.md.template')    (Join-Path $dest 'docs\설계\spec-기능이름.md')
$handoffName = "docs\운영\{0}-시작-HANDOFF.md" -f (Get-Date -Format 'yyyy-MM-dd')
Copy-Item (Join-Path $kit 'templates\HANDOFF.md.template') (Join-Path $dest $handoffName)

# 4) memory.md — 결정·사고 회고를 시간순으로 쌓는 기억 (검증된 교훈은 CLAUDE.md 규칙으로 승격)
Set-Content -Path (Join-Path $dest 'memory.md') -Encoding UTF8 -Value @(
    '# memory — 결정과 경험의 기록',
    '',
    '> 사고·결정이 생길 때마다 아래에 한 칸씩 쌓는다. 같은 실수가 반복되면 CLAUDE.md 규칙으로 승격한다.',
    '',
    '## [날짜] [무슨 일]',
    '- 무슨 문제였고 / 왜 생겼고 / 어떻게 풀었나'
)

# 5) 스킬 복사
Copy-Item (Join-Path $kit '.claude\skills\*') (Join-Path $dest '.claude\skills') -Recurse

# 6) .env 자리와 .gitignore (비밀키는 코드 밖으로 — 기초편①)
Set-Content -Path (Join-Path $dest '.env.example') -Encoding UTF8 -Value @(
    '# 비밀키는 여기에 (이 파일을 복사해 .env 로 만들고 실제 값을 채운다)',
    'DATABASE_URL=',
    'API_KEY='
)
Set-Content -Path (Join-Path $dest '.gitignore') -Encoding UTF8 -Value @(
    '.env',
    'node_modules/'
)

# 7) git 시작 + 첫 저장점 (#9 되돌릴 길)
Push-Location $dest
git init | Out-Null
git add .
git commit -m "프로젝트 시작 — 헌법·산출물 폴더·스킬 뼈대" | Out-Null
Pop-Location

Write-Host ""
Write-Host "[완료] $Name 프로젝트가 만들어졌습니다." -ForegroundColor Green
Write-Host ""
Write-Host "다음 할 일:"
Write-Host "  1. $Name\CLAUDE.md 를 열어 [대괄호]를 채운다 (절대 규칙이 제일 중요)"
Write-Host "  2. docs\기획\ 에 자료조사·기획서부터, 그다음 docs\설계\spec-기능이름.md"
Write-Host "  3. Claude Code를 열고 시작한다 — 큰 지시엔 /readback (복명복창)"
