$ErrorActionPreference = "Stop"
param([switch]$All)
function Has-Command([string]$name) { $null -ne (Get-Command $name -ErrorAction SilentlyContinue) }
Write-Host "Installing tools..."
if (Has-Command "winget") {
  winget install --id Microsoft.AzureCLI --exact --accept-source-agreements --accept-package-agreements --silent | Out-Null
  winget install --id Git.Git --exact --accept-source-agreements --accept-package-agreements --silent | Out-Null
  winget install --id Python.Python.3.11 --exact --accept-source-agreements --accept-package-agreements --silent | Out-Null
  winget install --id jqlang.jq --exact --accept-source-agreements --accept-package-agreements --silent | Out-Null
} else {
  Write-Host "winget not found. Please install Azure CLI, Git, Python 3.11, jq manually."
}
if (Has-Command "pipx") {
  pipx install databricks --force
} elseif (Has-Command "python") {
  python -m pip install --upgrade pip
  python -m pip install --user databricks
} elseif (Has-Command "py") {
  py -3 -m pip install --upgrade pip
  py -3 -m pip install --user databricks
} else {
  Write-Host "Python not found; cannot install Databricks CLI."
}
Write-Host "Done."
