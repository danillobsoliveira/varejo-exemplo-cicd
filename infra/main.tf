provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "dev" {
  name     = "rg-varejo-cicd-dev"
  location = "eastus2"

  tags = {
    projeto   = "varejo-exemplo"
    ambiente  = "dev"
    origem    = "terraform"
    publicado = "github-actions"
  }
}
