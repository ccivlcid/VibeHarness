# VibeHarness Environment Check — Windows (PowerShell)
# Usage: powershell -ExecutionPolicy Bypass -File scripts/check-env.ps1

$Pass = 0
$Fail = 0

Write-Host ""
Write-Host "========================================" -ForegroundColor Blue
Write-Host "  VibeHarness Environment Check" -ForegroundColor Blue
Write-Host "========================================" -ForegroundColor Blue
Write-Host ""

function Check-Tool {
    param(
        [string]$Name,
        [string]$Command,
        [string]$InstallHint
    )

    try {
        $output = & $Command --version 2>&1 | Select-Object -First 1
        Write-Host "  [OK] $Name - $output" -ForegroundColor Green
        $script:Pass++
    } catch {
        Write-Host "  [MISSING] $Name - install required" -ForegroundColor Red
        Write-Host "            $InstallHint" -ForegroundColor Yellow
        $script:Fail++
    }
}

Write-Host "== Required Tools ==" -ForegroundColor Blue
Write-Host ""

Check-Tool "Node.js (18+)" "node" "https://nodejs.org - download LTS"
Check-Tool "npm" "npm" "Included with Node.js"
Check-Tool "Git" "git" "https://git-scm.com - download"

Write-Host ""
Write-Host "== Optional (Python projects only) ==" -ForegroundColor Blue
Write-Host ""

try {
    $pyVersion = & python --version 2>&1
    Write-Host "  [OK] Python - $pyVersion" -ForegroundColor Green
    $Pass++
} catch {
    Write-Host "  [N/A] Python - only needed for AI/data projects" -ForegroundColor Yellow
    Write-Host "        https://python.org - check 'Add to PATH'" -ForegroundColor Yellow
}

Write-Host ""

# Node.js version check
try {
    $nodeVersion = (node -v) -replace 'v', ''
    $nodeMajor = $nodeVersion.Split('.')[0]
    if ([int]$nodeMajor -lt 18) {
        Write-Host "  [WARNING] Node.js v$nodeMajor is too old. v18+ required." -ForegroundColor Red
        Write-Host "            https://nodejs.org - update to LTS" -ForegroundColor Yellow
        $Fail++
    }
} catch {
    # node not found, already reported above
}

Write-Host "========================================" -ForegroundColor Blue
if ($Fail -eq 0) {
    Write-Host "  All required tools are installed!" -ForegroundColor Green
} else {
    Write-Host "  $Fail item(s) need attention." -ForegroundColor Yellow
}
Write-Host "========================================" -ForegroundColor Blue
Write-Host ""
