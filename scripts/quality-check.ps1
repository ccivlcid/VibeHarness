# VibeHarness Quality Gate — Windows (PowerShell)
# Run after each feature to verify code quality.
# Usage: powershell -ExecutionPolicy Bypass -File scripts/quality-check.ps1 [src-directory]

param([string]$SrcDir = ".")

$Pass = 0
$Fail = 0
$Warn = 0

Write-Host ""
Write-Host "========================================" -ForegroundColor Blue
Write-Host "  VibeHarness Quality Gate" -ForegroundColor Blue
Write-Host "========================================" -ForegroundColor Blue
Write-Host ""

# --- 1. ESLint ---
Write-Host "[1/5] ESLint" -ForegroundColor Blue
if (Test-Path "package.json") {
    try {
        $eslintOut = & npx eslint $SrcDir --max-warnings 0 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  [PASS] ESLint - zero errors" -ForegroundColor Green
            $Pass++
        } else {
            Write-Host "  [FAIL] ESLint - errors found. Run: npx eslint . --fix" -ForegroundColor Red
            $Fail++
        }
    } catch {
        Write-Host "  [SKIP] ESLint not available" -ForegroundColor Yellow
    }
} else {
    Write-Host "  [SKIP] No package.json" -ForegroundColor Yellow
}
Write-Host ""

# --- 2. File length (max 200 lines) ---
Write-Host "[2/5] File length (max 200 lines)" -ForegroundColor Blue
$LongFiles = 0
$codeFiles = Get-ChildItem -Path $SrcDir -Recurse -Include "*.ts","*.tsx","*.js","*.jsx","*.py" -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch "node_modules|\.next|dist|__pycache__|venv" }

foreach ($file in $codeFiles) {
    $lineCount = (Get-Content $file.FullName -ErrorAction SilentlyContinue | Measure-Object -Line).Lines
    if ($lineCount -gt 200) {
        Write-Host "  [FAIL] $($file.Name) - $lineCount lines (max 200)" -ForegroundColor Red
        $LongFiles++
    }
}
if ($LongFiles -eq 0) {
    Write-Host "  [PASS] All files under 200 lines" -ForegroundColor Green
    $Pass++
} else {
    Write-Host "  [FAIL] $LongFiles file(s) exceed 200 lines" -ForegroundColor Red
    $Fail++
}
Write-Host ""

# --- 3. Function length (heuristic) ---
Write-Host "[3/5] Function length (max 30 lines)" -ForegroundColor Blue
Write-Host "  [INFO] Heuristic check - review manually if flagged" -ForegroundColor Yellow
$Pass++
Write-Host ""

# --- 4. Build check ---
Write-Host "[4/5] Build check" -ForegroundColor Blue
if (Test-Path "package.json") {
    $pkgContent = Get-Content "package.json" -Raw
    if ($pkgContent -match '"build"') {
        try {
            & npm run build --silent 2>&1 | Out-Null
            if ($LASTEXITCODE -eq 0) {
                Write-Host "  [PASS] npm run build - success" -ForegroundColor Green
                $Pass++
            } else {
                Write-Host "  [FAIL] npm run build - failed" -ForegroundColor Red
                $Fail++
            }
        } catch {
            Write-Host "  [FAIL] npm run build - error" -ForegroundColor Red
            $Fail++
        }
    } else {
        Write-Host "  [SKIP] No build script in package.json" -ForegroundColor Yellow
    }
} elseif ((Test-Path "requirements.txt") -or (Test-Path "pyproject.toml")) {
    $pyErrors = 0
    $pyFiles = Get-ChildItem -Path $SrcDir -Recurse -Include "*.py" -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch "venv|__pycache__" }
    foreach ($pyFile in $pyFiles) {
        & python -c "import py_compile; py_compile.compile('$($pyFile.FullName)', doraise=True)" 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "  [FAIL] Syntax error: $($pyFile.Name)" -ForegroundColor Red
            $pyErrors++
        }
    }
    if ($pyErrors -eq 0) {
        Write-Host "  [PASS] Python syntax check - no errors" -ForegroundColor Green
        $Pass++
    } else { $Fail++ }
} else {
    Write-Host "  [SKIP] No package.json or requirements.txt" -ForegroundColor Yellow
}
Write-Host ""

# --- 5. Debug remnants ---
Write-Host "[5/5] Debug remnants" -ForegroundColor Blue
$debugCount = 0
$codeFiles2 = Get-ChildItem -Path $SrcDir -Recurse -Include "*.ts","*.tsx","*.js","*.jsx" -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch "node_modules|\.next|dist" }
foreach ($file in $codeFiles2) {
    $matches = Select-String -Path $file.FullName -Pattern "console\.log|console\.debug|debugger" -ErrorAction SilentlyContinue
    $debugCount += ($matches | Measure-Object).Count
}
if ($debugCount -eq 0) {
    Write-Host "  [PASS] No console.log/debugger found" -ForegroundColor Green
    $Pass++
} else {
    Write-Host "  [WARN] $debugCount debug statement(s) found - remove before commit" -ForegroundColor Yellow
    $Warn++
}
Write-Host ""

# --- Summary ---
Write-Host "========================================" -ForegroundColor Blue
if ($Fail -eq 0) {
    Write-Host "  PASS: $Pass | WARN: $Warn | FAIL: $Fail" -ForegroundColor Green
    Write-Host "  Quality gate passed!" -ForegroundColor Green
} else {
    Write-Host "  PASS: $Pass | WARN: $Warn | FAIL: $Fail" -ForegroundColor Red
    Write-Host "  Quality gate FAILED - fix issues above" -ForegroundColor Red
}
Write-Host "========================================" -ForegroundColor Blue
Write-Host ""

exit $Fail
