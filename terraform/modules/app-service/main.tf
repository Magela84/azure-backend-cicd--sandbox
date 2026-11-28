

resource "azurerm_service_plan" "plan" {
  name                = var.service_plan_name
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = var.sku_name
}

resource "azurerm_linux_web_app" "app" {
  name                = var.app_name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.plan.id
  https_only          = true

  identity {
    type = "SystemAssigned"
  }

  app_settings = {
    WEBSITES_PORT = tostring(var.container_port)
  }

  site_config {
    container_registry_use_managed_identity = true
    health_check_path                       = "/health"

    application_stack {
      docker_image_name   = var.docker_image_name
      docker_registry_url = "https://${var.acr_login_server}"
    }
  }
}
