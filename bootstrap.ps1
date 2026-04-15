#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Bootstrap PM Skills for OpenCode in a new project directory.

.DESCRIPTION
    Pulls the OpenCode-adapted PM Skills toolkit from your fork and sets it up
    in the current project directory. Preserves any existing files (no overwrites
    unless -Force is specified).

.PARAMETER ProjectDir
    Target project directory. Defaults to current directory.

.PARAMETER SkillsPreset
    Which skills to deploy locally:
      core     - 9 core skills (default, covers all 7 commands)
      full     - All 47 skills from the fork (requires git)
      minimal  - AGENTS.md + commands only (no local skill files)

.PARAMETER Force
    Overwrite existing files.

.PARAMETER NoBanner
    Suppress the setup summary banner.

.EXAMPLE
    # Deploy to current directory with core skills
    irm https://raw.githubusercontent.com/dzentec/Product-Manager-Skills-OCODE/main/bootstrap.ps1 | iex

.EXAMPLE
    # Deploy to a specific project directory
    .\bootstrap.ps1 -ProjectDir "D:\Projects\MyProduct" -SkillsPreset full

.EXAMPLE
    # Minimal setup (commands only, no local skills)
    .\bootstrap.ps1 -SkillsPreset minimal

.NOTES
    Source: https://github.com/dzentec/Product-Manager-Skills-OCODE
    License: CC BY-NC-SA 4.0
#>

param(
    [string]$ProjectDir = ".",
    [ValidateSet("core", "full", "minimal")]
    [string]$SkillsPreset = "core",
    [switch]$Force,
    [switch]$NoBanner
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# ─── Config ───────────────────────────────────────────────────────────────────

$FORK_REPO   = "https://github.com/dzentec/Product-Manager-Skills-OCODE"
$RAW_BASE    = "https://raw.githubusercontent.com/dzentec/Product-Manager-Skills-OCODE/opencode"

# Core skills deployed locally (cover all 7 slash commands)
$CORE_SKILLS = @(
    "discovery-interview-prep",
    "problem-framing-canvas",
    "prioritization-advisor",
    "pol-probe-advisor",
    "opportunity-solution-tree",
    "jobs-to-be-done",
    "user-story",
    "prd-development",
    "altitude-horizon-framework"
)

# All 7 OpenCode commands
$COMMANDS = @(
    "discover",
    "strategy",
    "write-prd",
    "plan-roadmap",
    "prioritize",
    "leadership-transition",
    "pm-help"
)

# ─── Helpers ──────────────────────────────────────────────────────────────────

function Write-Step($msg) { Write-Host "  → $msg" -ForegroundColor Cyan }
function Write-Ok($msg)   { Write-Host "  ✓ $msg" -ForegroundColor Green }
function Write-Skip($msg) { Write-Host "  ~ $msg" -ForegroundColor DarkGray }
function Write-Warn($msg) { Write-Host "  ⚠ $msg" -ForegroundColor Yellow }
function Write-Fail($msg) { Write-Host "  ✗ $msg" -ForegroundColor Red }

function Ensure-Dir($path) {
    if (-not (Test-Path $path)) {
        New-Item -ItemType Directory -Path $path -Force | Out-Null
    }
}

function Download-File($url, $dest) {
    if ((Test-Path $dest) -and -not $Force) {
        Write-Skip "Already exists: $(Split-Path $dest -Leaf)"
        return
    }
    try {
        Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing -ErrorAction Stop
        Write-Ok "Downloaded: $(Split-Path $dest -Leaf)"
    } catch {
        Write-Warn "Could not download $url — skipping. ($($_.Exception.Message))"
    }
}

function Check-Prerequisites {
    # Check internet connectivity
    try {
        $null = Invoke-WebRequest -Uri "https://raw.githubusercontent.com" -UseBasicParsing -TimeoutSec 5
    } catch {
        throw "No internet connection. Cannot fetch files from GitHub."
    }

    # Check git (only required for 'full' preset)
    if ($SkillsPreset -eq "full") {
        if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
            throw "Git is required for the 'full' preset. Install git or use -SkillsPreset core instead."
        }
    }
}

# ─── Main ─────────────────────────────────────────────────────────────────────

$target = Resolve-Path $ProjectDir -ErrorAction SilentlyContinue
if (-not $target) {
    $target = $ProjectDir
    Ensure-Dir $target
}
$target = (Get-Item $target).FullName

if (-not $NoBanner) {
    Write-Host ""
    Write-Host "┌──────────────────────────────────────────────────────────┐" -ForegroundColor DarkCyan
    Write-Host "│  PM Skills → OpenCode Bootstrap                          │" -ForegroundColor DarkCyan
    Write-Host "│  Source: github.com/dzentec/Product-Manager-Skills-OCODE │" -ForegroundColor DarkCyan
    Write-Host "└──────────────────────────────────────────────────────────┘" -ForegroundColor DarkCyan
    Write-Host ""
    Write-Host "  Target  : $target" -ForegroundColor White
    Write-Host "  Preset  : $SkillsPreset" -ForegroundColor White
    Write-Host "  Force   : $Force" -ForegroundColor White
    Write-Host ""
}

# Prerequisites
Write-Host "Checking prerequisites..." -ForegroundColor White
Check-Prerequisites
Write-Ok "Internet connection OK"

# ─── Step 1: Root files ───────────────────────────────────────────────────────

Write-Host ""
Write-Host "Step 1/5  Root files" -ForegroundColor White

foreach ($file in @("AGENTS.md", "README.md", "START_HERE.md", ".gitignore")) {
    Download-File "$RAW_BASE/$file" (Join-Path $target $file)
}

# ─── Step 2: OpenCode commands ────────────────────────────────────────────────

Write-Host ""
Write-Host "Step 2/5  Slash commands (.opencode/commands/)" -ForegroundColor White

$commandsDir = Join-Path $target ".opencode\commands"
Ensure-Dir $commandsDir

foreach ($cmd in $COMMANDS) {
    Download-File "$RAW_BASE/.opencode/commands/$cmd.md" (Join-Path $commandsDir "$cmd.md")
}

# ─── Step 3: Skills context index ────────────────────────────────────────────

Write-Host ""
Write-Host "Step 3/5  Skills index (.opencode/skills/pm-core/)" -ForegroundColor White

$indexDir = Join-Path $target ".opencode\skills\pm-core"
Ensure-Dir $indexDir
Download-File "$RAW_BASE/.opencode/skills/pm-core/index.md" (Join-Path $indexDir "index.md")

# ─── Step 4: Skill files ─────────────────────────────────────────────────────

Write-Host ""
Write-Host "Step 4/5  Skills ($SkillsPreset preset)" -ForegroundColor White

$skillsDir = Join-Path $target "skills"
Ensure-Dir $skillsDir

switch ($SkillsPreset) {
    "minimal" {
        Write-Skip "Skipping skill files (minimal preset)"
    }

    "core" {
        foreach ($skill in $CORE_SKILLS) {
            $skillDir = Join-Path $skillsDir $skill
            Ensure-Dir $skillDir
            Download-File "$RAW_BASE/skills/$skill/SKILL.md" (Join-Path $skillDir "SKILL.md")
        }
    }

    "full" {
        Write-Step "Cloning full skill library from fork..."
        $tmpDir = Join-Path $env:TEMP "pm-skills-ocode-$(Get-Random)"
        try {
            git clone --depth 1 --quiet $FORK_REPO $tmpDir
            if (Test-Path (Join-Path $tmpDir "skills")) {
                $srcSkills = Join-Path $tmpDir "skills"
                Get-ChildItem $srcSkills -Directory | ForEach-Object {
                    $destSkill = Join-Path $skillsDir $_.Name
                    if ((Test-Path $destSkill) -and -not $Force) {
                        Write-Skip "Already exists: $($_.Name)"
                    } else {
                        Copy-Item $_.FullName $destSkill -Recurse -Force
                        Write-Ok "Copied: $($_.Name)"
                    }
                }
            }
        } finally {
            if (Test-Path $tmpDir) {
                Remove-Item $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    }
}

# ─── Step 5: Catalog + docs ───────────────────────────────────────────────────

Write-Host ""
Write-Host "Step 5/5  Catalog & docs" -ForegroundColor White

$catalogDir = Join-Path $target "catalog"
Ensure-Dir $catalogDir
Download-File "$RAW_BASE/catalog/skills-by-type.md" (Join-Path $catalogDir "skills-by-type.md")
Download-File "$RAW_BASE/catalog/commands.md"        (Join-Path $catalogDir "commands.md")

$docsDir = Join-Path $target "docs"
Ensure-Dir $docsDir
Download-File "$RAW_BASE/docs/Using PM Skills with OpenCode.md" (Join-Path $docsDir "Using PM Skills with OpenCode.md")

# ─── Done ─────────────────────────────────────────────────────────────────────

Write-Host ""
Write-Host "┌──────────────────────────────────────────────────────────┐" -ForegroundColor Green
Write-Host "│  ✓ PM Skills deployed successfully!                      │" -ForegroundColor Green
Write-Host "└──────────────────────────────────────────────────────────┘" -ForegroundColor Green
Write-Host ""
Write-Host "  Next steps:" -ForegroundColor White
Write-Host ""
Write-Host "    1. Open this folder in OpenCode:" -ForegroundColor White
Write-Host "       cd `"$target`"" -ForegroundColor DarkGray
Write-Host "       opencode" -ForegroundColor DarkGray
Write-Host ""
Write-Host "    2. Run your first command:" -ForegroundColor White
Write-Host "       /pm-help   ← find the right skill for your situation" -ForegroundColor DarkGray
Write-Host "       /discover  ← start product discovery" -ForegroundColor DarkGray
Write-Host ""

if ($SkillsPreset -ne "full") {
    Write-Host "    3. Want all 47 skills locally? Re-run with:" -ForegroundColor White
    Write-Host "       .\bootstrap.ps1 -SkillsPreset full" -ForegroundColor DarkGray
    Write-Host ""
}

Write-Host "  Docs: $target\docs\Using PM Skills with OpenCode.md" -ForegroundColor DarkGray
Write-Host "  Repo: $FORK_REPO" -ForegroundColor DarkGray
Write-Host ""
