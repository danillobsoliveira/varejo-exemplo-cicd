resource "azurerm_storage_account" "lake" {
  name                = "stvarejolake${var.ambiente}26030"
  resource_group_name = azurerm_resource_group.principal.name
  location            = azurerm_resource_group.principal.location

  account_tier             = "Standard"
  account_replication_type = "LRS"
  is_hns_enabled           = true

  min_tls_version                 = "TLS1_2"
  shared_access_key_enabled       = false
  allow_nested_items_to_be_public = false
}

resource "azurerm_storage_container" "camadas" {
  for_each = toset(["bronze", "prata", "ouro"])

  name               = each.key
  storage_account_id = azurerm_storage_account.lake.id
}
