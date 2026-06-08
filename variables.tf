variable "name" {
  description = "Name of the Log Analytics workspace."
  type        = string

  validation {
    condition     = length(var.name) >= 4 && length(var.name) <= 63
    error_message = "Workspace name must be between 4 and 63 characters."
  }
}

variable "resource_group_name" {
  description = "Resource group in which the workspace is created."
  type        = string
}

variable "location" {
  description = "Azure region for the workspace."
  type        = string
}

variable "sku" {
  description = "Pricing SKU for the workspace."
  type        = string
  default     = "PerGB2018"

  validation {
    condition     = contains(["Free", "PerNode", "Premium", "Standard", "Standalone", "Unlimited", "CapacityReservation", "PerGB2018"], var.sku)
    error_message = "Invalid SKU. See azurerm_log_analytics_workspace docs for allowed values."
  }
}

variable "retention_in_days" {
  description = "Retention period (days). Allowed range is 30-730."
  type        = number
  default     = 30

  validation {
    condition     = var.retention_in_days >= 30 && var.retention_in_days <= 730
    error_message = "retention_in_days must be between 30 and 730."
  }
}

variable "tags" {
  description = "Map of tags applied to the workspace."
  type        = map(string)
  default     = {}
}
