# 사용법: .\scripts\setup_env.ps1
param(
    [string]$VenvName = ".venv",
    [string]$PythonCmd = "python"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

if ($env:MYPROJECT_PYTHON -and $PythonCmd -eq "python") {
    $PythonCmd = $env:MYPROJECT_PYTHON
}

Write-Host "==> Python 버전 확인" -ForegroundColor Cyan
$ver = & $PythonCmd -c "import sys; print('%d.%d' % sys.version_info[:2])"
if ([version]$ver -lt [version]"3.10") { throw "Python 3.10 이상이 필요합니다 (현재 $ver)" }

if (-not (Test-Path $VenvName)) {
    Write-Host "==> 가상환경 생성: $VenvName" -ForegroundColor Cyan
    & $PythonCmd -m venv $VenvName
}

$Py = Join-Path $VenvName "Scripts\python.exe"

Write-Host "==> 패키지 설치" -ForegroundColor Cyan
& $Py -m pip install --upgrade pip
& $Py -m pip install -r requirements-dev.txt
& $Py -m pip install -e .

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host ".env 생성됨. 필요한 값을 채워주세요." -ForegroundColor Yellow
}

if (Test-Path ".git") {
    Write-Host "==> Git hook 경로 설정" -ForegroundColor Cyan
    git config core.hooksPath scripts/hooks
}

& (Join-Path $PSScriptRoot "check_env.ps1") -VenvName $VenvName
