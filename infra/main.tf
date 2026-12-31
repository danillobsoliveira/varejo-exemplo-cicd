provider "azurerm" {
  features {
    storage {
      data_plane_available = false
    }
  }
}

resource "azurerm_resource_group" "principal" {
  name     = "rg-varejo-cicd-${var.ambiente}"
  location = "eastus2"

  tags = {
    projeto   = "varejo-exemplo"
    ambiente  = var.ambiente
    origem    = "terraform"
    publicado = "github-actions"
  }
}

moved {
  from = azurerm_resource_group.dev
  to   = azurerm_resource_group.principal
}
