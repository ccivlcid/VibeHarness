# VibeHarness Security Check — Windows (PowerShell)
# Run before deployment or after adding auth/API features.
# Usage: powershell -ExecutionPolicy Bypass -File scripts/security-check.ps1 [src-directory]

param([string]$SrcDir = ".")

$Pass = 0
$Fail = 0
$Warn = 0

Write-Host ""
Write-Host "========================================" -ForegroundColor Blue
Write-Host "  VibeHarness Security Check" -ForegroundColor Blue
Write-Host "========================================" -ForegroundColor Blue
Write-Host ""

# --- 1. Hardcoded secrets ---
Write-Host "[1/6] Hardcoded secrets scan" -ForegroundColor Blue
$secretCount = 0
$codeFiles = Get-ChildItem -Path $SrcDir -Recurse -Include "*.ts","*.tsx","*.js","*.jsx","*.py" -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch "node_modules|\.next|dist|venv|\.env" }
foreach ($file in $codeFiles) {
    $matches = Select-String -Path $file.FullName -Pattern '(api[_-]?key|api[_-]?secret|password|secret[_-]?key|access[_-]?token)\s*[:=]\s*["\x27][^"\x27]{8,}' -ErrorAction SilentlyContinue
    $filtered = $matches | Where-Object { $_.Line -notmatch 'process\.env|os\.environ|env\(|getenv|\.env|example|placeholder|change.me|your-' }
    $secretCount += ($filtered | Measure-Object).Count
}
if ($secretCount -eq 0) {
    Write-Host "  [PASS] No hardcoded secrets detected" -ForegroundColor Green
    $Pass++
} else {
    Write-Host "  [FAIL] $secretCount potential hardcoded secret(s) - move to .env" -ForegroundColor Red
    $Fail++
}
Write-Host ""

# --- 2. .env in .gitignore ---
Write-Host "[2/6] .env protection" -ForegroundColor Blue
if (Test-Path ".gitignore") {
    $gitignore = Get-Content ".gitignore" -Raw
    if ($gitignore -match "\.env") {
        Write-Host "  [PASS] .env is in .gitignore" -ForegroundColor Green
        $Pass++
    } else {
        Write-Host "  [FAIL] .env is NOT in .gitignore - add it now" -ForegroundColor Red
        $Fail++
    }
} else {
    Write-Host "  [WARN] No .gitignore found" -ForegroundColor Yellow
    $Warn++
}
Write-Host ""

# --- 3. Dependency audit ---
Write-Host "[3/6] Dependency audit" -ForegroundColor Blue
if ((Test-Path "package-lock.json") -or (Test-Path "package.json")) {
    try {
        $auditOut = & npm audit --json 2>&1
        $critCount = ($auditOut | Select-String '"severity":"critical"' | Measure-Object).Count
        $highCount = ($auditOut | Select-String '"severity":"high"' | Measure-Object).Count
        if ($critCount -eq 0 -and $highCount -eq 0) {
            Write-Host "  [PASS] npm audit - no critical/high issues" -ForegroundColor Green
            $Pass++
        } else {
            Write-Host "  [FAIL] npm audit - critical: $critCount, high: $highCount" -ForegroundColor Red
            $Fail++
        }
    } catch {
        Write-Host "  [SKIP] npm audit failed" -ForegroundColor Yellow
    }
} else {
    Write-Host "  [SKIP] No package.json" -ForegroundColor Yellow
}
Write-Host ""

# --- 4. Dangerous patterns ---
Write-Host "[4/6] Dangerous code patterns" -ForegroundColor Blue
$dangerCount = 0
foreach ($file in $codeFiles) {
    $matches = Select-String -Path $file.FullName -Pattern 'eval\(|innerHTML\s*=|dangerouslySetInnerHTML|exec\(' -ErrorAction SilentlyContinue
    $dangerCount += ($matches | Measure-Object).Count
}
if ($dangerCount -eq 0) {
    Write-Host "  [PASS] No eval/innerHTML/dangerouslySetInnerHTML" -ForegroundColor Green
    $Pass++
} else {
    Write-Host "  [FAIL] $dangerCount dangerous pattern(s) found" -ForegroundColor Red
    $Fail++
}
Write-Host ""

# --- 5. CORS wildcard ---
Write-Host "[5/6] CORS configuration" -ForegroundColor Blue
$corsWild = 0
foreach ($file in $codeFiles) {
    $matches = Select-String -Path $file.FullName -Pattern 'origin:\s*[''\"]\*[''"]' -ErrorAction SilentlyContinue
    $corsWild += ($matches | Measure-Object).Count
}
if ($corsWild -eq 0) {
    Write-Host "  [PASS] No CORS wildcard (*) found" -ForegroundColor Green
    $Pass++
} else {
    Write-Host "  [WARN] CORS origin: '*' found - restrict in production" -ForegroundColor Yellow
    $Warn++
}
Write-Host ""

# --- 6. Error details exposure ---
Write-Host "[6/6] Error detail exposure" -ForegroundColor Blue
$errExpose = 0
foreach ($file in $codeFiles) {
    $matches = Select-String -Path $file.FullName -Pattern 'err\.stack|err\.message|traceback|stack_trace' -ErrorAction SilentlyContinue
    $resMatches = $matches | Where-Object { $_.Line -match 'res\.|response\.|json\(' }
    $errExpose += ($resMatches | Measure-Object).Count
}
if ($errExpose -eq 0) {
    Write-Host "  [PASS] No error details in responses" -ForegroundColor Green
    $Pass++
} else {
    Write-Host "  [WARN] $errExpose possible error detail exposure(s)" -ForegroundColor Yellow
    $Warn++
}
Write-Host ""

# --- Summary ---
Write-Host "========================================" -ForegroundColor Blue
if ($Fail -eq 0) {
    Write-Host "  PASS: $Pass | WARN: $Warn | FAIL: $Fail" -ForegroundColor Green
    Write-Host "  Security check passed!" -ForegroundColor Green
} else {
    Write-Host "  PASS: $Pass | WARN: $Warn | FAIL: $Fail" -ForegroundColor Red
    Write-Host "  Security check FAILED - fix issues above" -ForegroundColor Red
}
Write-Host "========================================" -ForegroundColor Blue
Write-Host ""

exit $Fail
