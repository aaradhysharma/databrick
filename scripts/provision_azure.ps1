param(
  [Parameter(Mandatory=$true)][string]$SubscriptionId,
  [Parameter(Mandatory=$true)][string]$ResourceGroup,
  [Parameter(Mandatory=$true)][string]$WorkspaceName,
  [Parameter(Mandatory=$true)][string]$Region,
  [ValidateSet("standard","premium","trial")][string]$Sku = "standard"
)
$ErrorActionPreference = "Stop"
az account set --subscription $SubscriptionId | Out-Null
az group create -n $ResourceGroup -l $Region | Out-Null
az extension add -n databricks | Out-Null
az databricks workspace create -g $ResourceGroup -n $WorkspaceName -l $Region --sku $Sku | Out-Null
az databricks workspace show -g $ResourceGroup -n $WorkspaceName -o json
