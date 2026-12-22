# 사용법: .\scripts\check_env.ps1
param([string]$VenvName = ".venv")

$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root
$script:Fail = 0

function Check([string]$Label, [bool]$Cond) {
    if ($Cond) {
        Write-Host "[OK]   $Label" -ForegroundColor Green
    } else {
        Write-Host "[FAIL] $Label" -ForegroundColor Red
        $script:Fail++
    }
}

$Py = Join-Path $VenvName "Scripts\python.exe"

Check "가상환경 존재 ($VenvName)" (Test-Path $Py)
Check ".env 파일 존재" (Test-Path ".env")

if (Test-Path $Py) {
    & $Py -c "import sys; assert sys.version_info >= (3,10)" 2>$null
    Check "Python 3.10 이상" ($LASTEXITCODE -eq 0)

    & $Py -c "import myproject.config" 2>$null
    Check "패키지 import 가능 (myproject)" ($LASTEXITCODE -eq 0)

    & $Py -c "import pytest, dotenv" 2>$null
    Check "필수 패키지 설치 (pytest, dotenv)" ($LASTEXITCODE -eq 0)
}

$hooks = git config core.hooksPath 2>$null
Check "git hook 경로 설정 (scripts/hooks)" ($hooks -eq "scripts/hooks")

$tracked = git ls-files data 2>$null | Where-Object { $_ -notmatch '\.gitkeep$' }
Check "data/ 파일이 Git에 추적되지 않음" (-not $tracked)

if ($script:Fail -gt 0) {
    Write-Host "`n환경 점검 실패: $($script:Fail)건. setup_env.ps1을 실행하세요." -ForegroundColor Red
    exit 1
}
Write-Host "`n환경 점검 통과" -ForegroundColor Green
exit 0
