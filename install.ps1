# VibeHarness Installer — Windows (PowerShell)
# Usage: powershell -ExecutionPolicy Bypass -File install.ps1 C:\path\to\my-project

param(
    [string]$Target
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host ""
Write-Host "========================================" -ForegroundColor Blue
Write-Host "  VibeHarness Installer" -ForegroundColor Blue
Write-Host "========================================" -ForegroundColor Blue
Write-Host ""

# --- Get target directory ---
if (-not $Target) {
    Write-Host "Usage: powershell -File install.ps1 C:\path\to\my-project" -ForegroundColor Yellow
    Write-Host ""
    $Target = Read-Host "Enter your project folder path"
}

if (-not $Target) {
    Write-Host "Project path is required." -ForegroundColor Red
    exit 1
}

# Create target if it doesn't exist
if (-not (Test-Path $Target)) {
    Write-Host "Creating folder: $Target" -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $Target -Force | Out-Null
}

$Target = (Resolve-Path $Target).Path
Write-Host "Install target: $Target" -ForegroundColor Green
Write-Host ""

# --- Select tools ---
Write-Host "Which AI tool do you use? (enter number, comma-separated for multiple)"
Write-Host ""
Write-Host "  1) Claude Code"
Write-Host "  2) Cursor"
Write-Host "  3) Gemini CLI / Google Antigravity"
Write-Host "  4) Codex"
Write-Host "  5) All of the above"
Write-Host ""
$Choice = Read-Host "Select (e.g. 1 or 1,2 or 5)"

$Claude = $false; $Cursor = $false; $Gemini = $false; $Codex = $false

if ($Choice -match "5") {
    $Claude = $true; $Cursor = $true; $Gemini = $true; $Codex = $true
} else {
    if ($Choice -match "1") { $Claude = $true }
    if ($Choice -match "2") { $Cursor = $true }
    if ($Choice -match "3") { $Gemini = $true }
    if ($Choice -match "4") { $Codex = $true }
}

if (-not ($Claude -or $Cursor -or $Gemini -or $Codex)) {
    Write-Host "Please select at least one tool." -ForegroundColor Red
    exit 1
}

Write-Host ""

# --- Copy helper ---
function Copy-Safe {
    param([string]$Src, [string]$Dst)

    $name = Split-Path -Leaf $Dst

    if (Test-Path $Dst) {
        $overwrite = Read-Host "  $name already exists. Overwrite? (y/N)"
        if ($overwrite -ne "y" -and $overwrite -ne "Y") {
            Write-Host "  Skipped: $name"
            return
        }
    }

    $parentDir = Split-Path -Parent $Dst
    if (-not (Test-Path $parentDir)) {
        New-Item -ItemType Directory -Path $parentDir -Force | Out-Null
    }

    if (Test-Path $Src -PathType Container) {
        if (-not (Test-Path $Dst)) {
            New-Item -ItemType Directory -Path $Dst -Force | Out-Null
        }
        Copy-Item -Path "$Src\*" -Destination $Dst -Recurse -Force
    } else {
        Copy-Item -Path $Src -Destination $Dst -Force
    }
    Write-Host "  Copied: $name" -ForegroundColor Green
}

# --- Always copy: shared files ---
Write-Host "== Common Files ==" -ForegroundColor Blue
Copy-Safe "$ScriptDir\eslint.config.mjs" "$Target\eslint.config.mjs"
Copy-Safe "$ScriptDir\graph.json" "$Target\graph.json"
Copy-Safe "$ScriptDir\code-patterns.json" "$Target\code-patterns.json"
Copy-Safe "$ScriptDir\docs\references" "$Target\docs\references"
Copy-Safe "$ScriptDir\docs\skills" "$Target\docs\skills"
Copy-Safe "$ScriptDir\docs\recipes" "$Target\docs\recipes"
Copy-Safe "$ScriptDir\scripts" "$Target\scripts"
Write-Host ""

# --- Tool-specific files ---
if ($Claude) {
    Write-Host "== Claude Code ==" -ForegroundColor Blue
    Copy-Safe "$ScriptDir\CLAUDE.md" "$Target\CLAUDE.md"
    Copy-Safe "$ScriptDir\.claude\commands" "$Target\.claude\commands"
    Write-Host ""
}

if ($Cursor) {
    Write-Host "== Cursor ==" -ForegroundColor Blue
    Copy-Safe "$ScriptDir\.cursor\rules" "$Target\.cursor\rules"
    Copy-Safe "$ScriptDir\.cursor\skills" "$Target\.cursor\skills"
    Write-Host ""
}

if ($Gemini) {
    Write-Host "== Gemini / Antigravity ==" -ForegroundColor Blue
    Copy-Safe "$ScriptDir\GEMINI.md" "$Target\GEMINI.md"
    Copy-Safe "$ScriptDir\.agent\skills" "$Target\.agent\skills"
    Write-Host ""
}

if ($Codex) {
    Write-Host "== Codex ==" -ForegroundColor Blue
    Copy-Safe "$ScriptDir\AGENTS.md" "$Target\AGENTS.md"
    Write-Host ""
}

# --- Post-install verification ---
Write-Host "== Verification ==" -ForegroundColor Blue
$Missing = 0

function Check-Exists {
    param([string]$RelPath)
    if (-not (Test-Path "$Target\$RelPath")) {
        Write-Host "  [MISSING] $RelPath" -ForegroundColor Red
        $script:Missing++
    }
}

Check-Exists "eslint.config.mjs"
Check-Exists "graph.json"
Check-Exists "code-patterns.json"
Check-Exists "docs\references"
Check-Exists "docs\skills"
Check-Exists "docs\recipes"
Check-Exists "scripts"

if ($Claude) { Check-Exists "CLAUDE.md"; Check-Exists ".claude\commands" }
if ($Cursor) { Check-Exists ".cursor\rules"; Check-Exists ".cursor\skills" }
if ($Gemini) { Check-Exists "GEMINI.md"; Check-Exists ".agent\skills" }
if ($Codex) { Check-Exists "AGENTS.md" }

if ($Missing -eq 0) {
    Write-Host "  [OK] All files installed successfully" -ForegroundColor Green
} else {
    Write-Host "  $Missing file(s) missing - check list above" -ForegroundColor Red
}
Write-Host ""

# --- Done ---
Write-Host "========================================" -ForegroundColor Green
Write-Host "  Installation complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Installed to: $Target"
Write-Host ""
Write-Host "Next steps:"
Write-Host "  1. Open your AI tool in the project folder"
Write-Host '  2. Tell it what to build (e.g. "Build me a chat app")'
Write-Host ""
