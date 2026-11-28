resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

module "acr" {
  source = "../../modules/acr"

  acr_name            = var.acr_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku                 = "Premium"
}

module "app_service" {
  source = "../../modules/app-service"

  app_name            = var.app_name
  service_plan_name   = var.service_plan_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku_name            = "P1v2"
  docker_image_name   = var.docker_image_name
  acr_login_server    = module.acr.login_server
}

module "rbac" {
  source = "../../modules/rbac"

  acr_id       = module.acr.acr_id
  principal_id = module.app_service.principal_id
}