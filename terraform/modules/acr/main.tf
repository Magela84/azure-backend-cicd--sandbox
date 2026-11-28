
#checkov:skip=CKV_AZURE_164:Signed image trust is managed by the registry admission platform, not by this module.
resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.sku
  admin_enabled       = false

  anonymous_pull_enabled        = false
  data_endpoint_enabled         = true
  public_network_access_enabled = false
  zone_redundancy_enabled       = true
  quarantine_policy_enabled     = true

  retention_policy_in_days = 7

  georeplications {
    location                = var.location == "eastus" ? "westus" : "eastus"
    zone_redundancy_enabled = true
  }

}
