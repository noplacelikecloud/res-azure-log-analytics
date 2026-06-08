output "id" {
  description = "Full Azure resource ID of the workspace."
  value       = azurerm_log_analytics_workspace.this.id
}

output "workspace_id" {
  description = "GUID workspace ID used by agents to push telemetry."
  value       = azurerm_log_analytics_workspace.this.workspace_id
}

output "primary_shared_key" {
  description = "Primary shared key for agent authentication. Sensitive."
  value       = azurerm_log_analytics_workspace.this.primary_shared_key
  sensitive   = true
}

output "name" {
  description = "Workspace name."
  value       = azurerm_log_analytics_workspace.this.name
}
