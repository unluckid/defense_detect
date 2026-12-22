# 사용법: .\scripts\run.ps1 [-Module myproject.main] [-SkipTests]
param(
    [string]$Module = "myproject.main",
    [switch]$SkipTests,
    [string]$VenvName = ".venv"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root
$Py = Join-Path $VenvName "Scripts\python.exe"

& (Join-Path $PSScriptRoot "check_env.ps1") -VenvName $VenvName
if ($LASTEXITCODE -ne 0) { throw "환경 점검 실패로 중단합니다." }

if (-not $SkipTests) {
    Write-Host "==> 테스트 자동 생성" -ForegroundColor Cyan
    & $Py scripts/generate_tests.py
    Write-Host "==> 테스트 실행" -ForegroundColor Cyan
    & $Py -m pytest -q
    if ($LASTEXITCODE -ne 0) { throw "테스트 실패로 실행을 중단합니다." }
}

Write-Host "==> 실행: $Module" -ForegroundColor Cyan
& $Py -m $Module
