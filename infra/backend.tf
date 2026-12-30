terraform {
  backend "azurerm" {
    storage_account_name = "stvarejotf26030"
    container_name       = "tfstate"
    key                  = "dev.tfstate"
    use_azuread_auth     = true
  }
}
