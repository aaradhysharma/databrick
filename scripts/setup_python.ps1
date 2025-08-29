$ErrorActionPreference = "Stop"
$venv = Join-Path $PSScriptRoot "..\env\.venv"
if (Get-Command py -ErrorAction SilentlyContinue) { py -3.11 -m venv $venv } else { python -m venv $venv }
$python = Join-Path $venv "Scripts\python.exe"
& $python -m pip install --upgrade pip
& $python -m pip install -r (Join-Path $PSScriptRoot "..\env\requirements.txt")
