terraform {
  required_version = ">= 1.9.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

module "law" {
  source = "../.."

  name                = "law-example-westeurope"
  resource_group_name = "rg-example"
  location            = "westeurope"
}

output "workspace_id" {
  value = module.law.workspace_id
}
