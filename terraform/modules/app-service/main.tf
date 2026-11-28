

resource "azurerm_service_plan" "plan" {
  name                   = var.service_plan_name
  resource_group_name    = var.resource_group_name
  location               = var.location
  os_type                = "Linux"
  sku_name               = var.sku_name
  zone_balancing_enabled = true
  worker_count           = 2
}

#checkov:skip=CKV_AZURE_88:Azure Files is an application-specific storage requirement and is not provisioned by this module.
#checkov:skip=CKV_AZURE_13:Authentication requires an externally managed Entra app registration and is not provisioned here.
resource "azurerm_linux_web_app" "app" {
  name                          = var.app_name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  service_plan_id               = azurerm_service_plan.plan.id
  https_only                    = true
  public_network_access_enabled = false
  client_certificate_enabled    = true
  client_certificate_mode       = "Required"

  identity {
    type = "SystemAssigned"
  }

  app_settings = {
    WEBSITES_PORT = tostring(var.container_port)
  }

  site_config {
    container_registry_use_managed_identity = true
    health_check_path                       = "/health"
    always_on                               = true
    minimum_tls_version                     = "1.2"
    http2_enabled                           = true
    ftps_state                              = "Disabled"
    remote_debugging_enabled                = false

    cors {
      allowed_origins = ["https://localhost"]
    }

    application_stack {
      docker_image_name   = var.docker_image_name
      docker_registry_url = "https://${var.acr_login_server}"
    }
  }

  logs {
    detailed_error_messages = true
    failed_request_tracing  = true

    application_logs {
      file_system_level = "Information"
    }

    http_logs {
      file_system {
        retention_in_days = 7
        retention_in_mb   = 35
      }
    }
  }
}
