param(
  [Parameter(Mandatory=$true)][string]$ResourceGroup,
  [Parameter(Mandatory=$true)][string]$WorkspaceName
)
$ErrorActionPreference = "Stop"
$workspaceUrl = (az databricks workspace show -g $ResourceGroup -n $WorkspaceName --query "workspaceUrl" -o tsv).Trim()
if (-not $workspaceUrl) { throw "Workspace not found" }
$host = "https://$workspaceUrl"
Write-Host "Using host $host"
try {
  databricks auth login --host $host --auth-type azure-cli --profile azure-cli | Out-Null
  Write-Host "Configured Databricks CLI (new) with Azure CLI auth."
} catch {
  try {
    databricks configure --host $host --auth-type azure-cli --profile DEFAULT | Out-Null
    Write-Host "Configured Databricks CLI (legacy) with Azure CLI auth."
  } catch {
    Write-Warning "Failed to configure Databricks CLI. Ensure CLI is installed."
  }
}
