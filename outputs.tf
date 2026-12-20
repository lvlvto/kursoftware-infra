output "default_host_name" {
  value = azurerm_static_web_app.webapp.default_host_name
}

output "api_key" {
  value     = azurerm_static_web_app.webapp.api_key
  sensitive = true
}