# Azure Databricks Learning Project

This repo helps you learn Azure Databricks end-to-end: local dev, CLI, notebooks, and workspace automation.

## Quickstart
- Install tools: `scripts\install_tools.ps1 -All`
- Login Azure: `az login`
- Provision workspace: `scripts\provision_azure.ps1 -SubscriptionId <id> -ResourceGroup <rg> -WorkspaceName <name> -Region <region>`
- Configure Databricks CLI: `scripts\configure_databricks.ps1 -ResourceGroup <rg> -WorkspaceName <name>`
- Setup Python env: `scripts\setup_python.ps1`
- Open notebooks in Databricks: import from `notebooks/`

## Version
See `VERSION`. Version auto-bumps on each commit and shows bottom-right in notebooks.
