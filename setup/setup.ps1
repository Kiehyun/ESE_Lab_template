<#
.SYNOPSIS
  ESE_Lab_template 작업 환경 점검·설치 (Windows, VS Code 기준)

.DESCRIPTION
  옵션 없이 실행하면 설치 상태만 점검합니다(아무것도 바꾸지 않음).

    -Extensions  .vscode/extensions.json 의 권장 VS Code 확장 설치
    -Agents      AI 코딩 에이전트 CLI 설치: Claude Code(공식 설치 스크립트),
                 Codex CLI·Gemini CLI(npm, Node.js 필요)
    -Python      conda 환경 knue-python 생성/갱신(setup/environment.yml)
    -Skills      이 저장소의 논문 작성 스킬(.claude/skills)을 사용자 전역
                 (~/.claude/skills)에도 복사 → 다른 폴더에서도 사용 가능
    -All         위 전부

  예) powershell -ExecutionPolicy Bypass -File setup/setup.ps1 -Extensions
  VS Code: 터미널 > 작업 실행(Run Task) > "ESE: ..." 로도 실행할 수 있습니다.
#>
param(
  [switch]$Extensions,
  [switch]$Agents,
  [switch]$Python,
  [switch]$Skills,
  [switch]$All
)

$ErrorActionPreference = 'Continue'
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch {}
$Root = Split-Path -Parent $PSScriptRoot
if ($All) { $Extensions = $Agents = $Python = $Skills = $true }

function Test-Cmd($name) { [bool](Get-Command $name -ErrorAction SilentlyContinue) }
function Write-Row($label, $ok, $hint) {
  if ($ok) { Write-Host ("  [OK]   " + $label) -ForegroundColor Green }
  else     { Write-Host ("  [없음] " + $label + "  → " + $hint) -ForegroundColor Yellow }
}

Write-Host "`n== ESE_Lab_template 환경 점검 ==" -ForegroundColor Cyan
Write-Row "Git"                 (Test-Cmd git)      "https://git-scm.com/download/win (Claude Code에 필수)"
Write-Row "VS Code (code 명령)" (Test-Cmd code)     "VS Code 설치 후 PATH 등록(설치 옵션 'Add to PATH')"
Write-Row "LaTeX (lualatex)"    (Test-Cmd lualatex) "TeX Live 설치 → manual/3-VSCODE_TeXLive_SETUP.md"
Write-Row "latexmk"             (Test-Cmd latexmk)  "TeX Live에 포함(perl 필요)"
Write-Row "conda"               (Test-Cmd conda)    "Miniconda 설치 → manual/4-PYTHON_CONDA_VSCODE_SETUP.md"
Write-Row "Node.js (npm)"       (Test-Cmd npm)      "https://nodejs.org (Codex·Gemini CLI 설치에 필요)"
Write-Row "Claude Code"         (Test-Cmd claude)   "-Agents 로 설치"
Write-Row "Codex CLI"           (Test-Cmd codex)    "-Agents 로 설치(Node.js 필요)"
Write-Row "Gemini CLI"          (Test-Cmd gemini)   "-Agents 로 설치(Node.js 필요)"

$skillSrc = Join-Path $Root '.claude\skills'
$skillNames = @()
if (Test-Path $skillSrc) { $skillNames = (Get-ChildItem $skillSrc -Directory).Name }
Write-Host ("  [정보] 저장소 스킬 {0}개: {1}" -f $skillNames.Count, ($skillNames -join ', '))
Write-Host "         (이 폴더를 VS Code로 열고 Claude Code를 쓰면 설치 없이 자동으로 사용됩니다)"

if (-not ($Extensions -or $Agents -or $Python -or $Skills)) {
  Write-Host "`n설치하려면 옵션을 붙여 다시 실행하세요: -Extensions / -Agents / -Python / -Skills / -All`n"
  exit 0
}

# ── VS Code 확장 ───────────────────────────────────────
if ($Extensions) {
  Write-Host "`n== VS Code 확장 설치 ==" -ForegroundColor Cyan
  if (-not (Test-Cmd code)) { Write-Host "  code 명령이 없어 건너뜁니다." -ForegroundColor Yellow }
  else {
    $json = Get-Content (Join-Path $Root '.vscode\extensions.json') -Raw -Encoding UTF8
    $json = ($json -split "`n" | Where-Object { $_ -notmatch '^\s*//' }) -join "`n"
    $ids = (ConvertFrom-Json $json).recommendations
    foreach ($id in $ids) { Write-Host "  - $id"; code --install-extension $id --force | Out-Null }
  }
}

# ── AI 에이전트 CLI ────────────────────────────────────
if ($Agents) {
  Write-Host "`n== AI 코딩 에이전트 CLI 설치 ==" -ForegroundColor Cyan
  if (Test-Cmd claude) { Write-Host "  Claude Code: 이미 설치됨(업데이트: claude update)" }
  else {
    Write-Host "  Claude Code: 공식 설치 스크립트(https://claude.ai/install.ps1) 실행"
    Invoke-RestMethod https://claude.ai/install.ps1 | Invoke-Expression
  }
  if (Test-Cmd npm) {
    if (-not (Test-Cmd codex))  { Write-Host "  Codex CLI 설치";  npm install -g @openai/codex }
    else { Write-Host "  Codex CLI: 이미 설치됨" }
    if (-not (Test-Cmd gemini)) { Write-Host "  Gemini CLI 설치"; npm install -g @google/gemini-cli }
    else { Write-Host "  Gemini CLI: 이미 설치됨" }
  } else {
    Write-Host "  Node.js(npm)가 없어 Codex·Gemini CLI는 건너뜁니다. https://nodejs.org 설치 후 다시 실행하세요." -ForegroundColor Yellow
  }
  Write-Host "  ※ 설치 후에는 터미널(또는 VS Code)을 새로 열어야 명령이 인식됩니다. 처음 실행 시 각 서비스 로그인이 필요합니다."
}

# ── conda 환경 ─────────────────────────────────────────
if ($Python) {
  Write-Host "`n== conda 환경 knue-python ==" -ForegroundColor Cyan
  if (-not (Test-Cmd conda)) { Write-Host "  conda가 없어 건너뜁니다." -ForegroundColor Yellow }
  else {
    $envFile = Join-Path $Root 'setup\environment.yml'
    $exists = (conda env list) -match '^\s*knue-python\s'
    if ($exists) { conda env update -f $envFile --prune } else { conda env create -f $envFile }
    Write-Host "  VS Code: Ctrl+Shift+P > 'Python: Select Interpreter' > knue-python 선택"
  }
}

# ── 스킬 전역 설치 ─────────────────────────────────────
if ($Skills) {
  Write-Host "`n== 논문 작성 스킬 전역 설치 (~/.claude/skills) ==" -ForegroundColor Cyan
  $dst = Join-Path $HOME '.claude\skills'
  New-Item -ItemType Directory -Force $dst | Out-Null
  foreach ($n in $skillNames) {
    $target = Join-Path $dst $n
    if (Test-Path $target) { Remove-Item -Recurse -Force $target }
    Copy-Item -Recurse (Join-Path $skillSrc $n) $target
    Write-Host "  - $n"
  }
  Write-Host "  저장소를 git pull 로 갱신한 뒤 다시 실행하면 최신 스킬로 덮어씁니다."
}

Write-Host "`n완료. 다시 점검하려면 옵션 없이 실행하세요.`n" -ForegroundColor Cyan
