resource "azurerm_data_factory" "adf" {
  name                = "adf-varejo-${var.ambiente}-26030"
  resource_group_name = azurerm_resource_group.principal.name
  location            = azurerm_resource_group.principal.location

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_data_factory_linked_service_data_lake_storage_gen2" "lake" {
  name                 = "ls_lake"
  data_factory_id      = azurerm_data_factory.adf.id
  url                  = azurerm_storage_account.lake.primary_dfs_endpoint
  use_managed_identity = true
}
