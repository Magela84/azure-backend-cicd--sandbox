
output "app_service_id" {
  description = "Azure App Service resource ID"
  value       = azurerm_linux_web_app.app.id
}

output "default_hostname" {
  description = "App Service default hostname"
  value       = azurerm_linux_web_app.app.default_hostname
}

output "principal_id" {
  description = "Managed identity principal ID"
  value       = azurerm_linux_web_app.app.identity[0].principal_id
}
