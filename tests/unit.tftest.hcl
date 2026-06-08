mock_provider "azurerm" {}

variables {
  name                = "law-unit-test"
  resource_group_name = "rg-unit-test"
  location            = "westeurope"
}

run "plan_defaults" {
  command = plan

  assert {
    condition     = azurerm_log_analytics_workspace.this.sku == "PerGB2018"
    error_message = "Default SKU should be PerGB2018."
  }

  assert {
    condition     = azurerm_log_analytics_workspace.this.retention_in_days == 30
    error_message = "Default retention should be 30 days."
  }
}

run "plan_custom_retention" {
  command = plan

  variables {
    name                = "law-custom"
    resource_group_name = "rg-unit-test"
    location            = "westeurope"
    retention_in_days   = 90
  }

  assert {
    condition     = azurerm_log_analytics_workspace.this.retention_in_days == 90
    error_message = "Retention override was not propagated."
  }
}
