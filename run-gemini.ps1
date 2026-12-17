# Runs Gemini CLI unattended against PROMPT.md to build GarageBook.
# Requires: gemini-cli, Docker Desktop, and $env:DOCKERHUB_USERNAME (optionally $env:DOCKERHUB_TOKEN).
$ErrorActionPreference = 'Stop'
Set-Location -Path $PSScriptRoot
if (-not $env:DOCKERHUB_USERNAME) { Write-Error 'Set $env:DOCKERHUB_USERNAME first.'; exit 1 }
$prompt = Get-Content -Path (Join-Path $PSScriptRoot 'PROMPT.md') -Raw
gemini --yolo --prompt $prompt 2>&1 | Tee-Object -FilePath (Join-Path $PSScriptRoot 'gemini-run.log')
