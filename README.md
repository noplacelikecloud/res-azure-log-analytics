# res-azure-log-analytics

Generic, organization-wide resource module that provisions a single Azure
Log Analytics workspace, suitable as a diagnostic settings target for
other Azure resources.

## Usage

```hcl
module "law" {
  source  = "git::https://github.com/noplacelikecloud/res-azure-log-analytics.git?ref=v1.0.0"

  name                = "law-chatbot-prod"
  resource_group_name = "rg-chatbot-prod"
  location            = "westeurope"
  retention_in_days   = 30
  tags = {
    environment = "prod"
  }
}
```

## Inputs

| Name                | Type        | Default      | Description                                  |
| ------------------- | ----------- | ------------ | -------------------------------------------- |
| name                | string      | n/a          | Workspace name (4-63 chars).                 |
| resource_group_name | string      | n/a          | Hosting resource group.                      |
| location            | string      | n/a          | Azure region.                                |
| sku                 | string      | `PerGB2018`  | Pricing SKU.                                 |
| retention_in_days   | number      | `30`         | Retention period (30-730).                   |
| tags                | map(string) | `{}`         | Tags applied to the workspace.               |

## Outputs

| Name               | Description                                          |
| ------------------ | ---------------------------------------------------- |
| id                 | Full Azure resource ID.                              |
| workspace_id       | GUID workspace ID used by agents.                    |
| primary_shared_key | Primary shared key (sensitive).                      |
| name               | Workspace name.                                      |

## Tests

```bash
terraform init -backend=false
terraform test
```
