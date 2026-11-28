
output "role_assignment_id" {
  description = "ACR Pull role assignment ID"
  value       = azurerm_role_assignment.acr_pull.id
}
