data "azurerm_client_config" "atual" {}

resource "azurerm_key_vault" "cofre" {
  name                = "kv-varejo-${var.ambiente}-26030"
  resource_group_name = azurerm_resource_group.principal.name
  location            = azurerm_resource_group.principal.location
  tenant_id           = data.azurerm_client_config.atual.tenant_id
  sku_name            = "standard"

  rbac_authorization_enabled = true
  soft_delete_retention_days = 7
}
