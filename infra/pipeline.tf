resource "azurerm_data_factory_linked_custom_service" "github" {
  name            = "ls_github"
  data_factory_id = azurerm_data_factory.adf.id
  type            = "HttpServer"

  type_properties_json = jsonencode({
    url                = "https://raw.githubusercontent.com/"
    authenticationType = "Anonymous"
  })
}

resource "azurerm_data_factory_custom_dataset" "origem" {
  name            = "ds_origem_vendas"
  data_factory_id = azurerm_data_factory.adf.id
  type            = "Binary"

  linked_service {
    name = azurerm_data_factory_linked_custom_service.github.name
  }

  type_properties_json = jsonencode({
    location = {
      type        = "HttpServerLocation"
      relativeUrl = "danillobsoliveira/varejo-exemplo-cicd/main/dados/vendas.csv"
    }
  })
}

resource "azurerm_data_factory_custom_dataset" "destino" {
  name            = "ds_bronze_vendas"
  data_factory_id = azurerm_data_factory.adf.id
  type            = "Binary"

  linked_service {
    name = azurerm_data_factory_linked_service_data_lake_storage_gen2.lake.name
  }

  type_properties_json = jsonencode({
    location = {
      type       = "AzureBlobFSLocation"
      fileSystem = "bronze"
      folderPath = "vendas"
      fileName   = "vendas.csv"
    }
  })
}

resource "azurerm_data_factory_pipeline" "ingestao" {
  name            = "pl_ingestao_vendas"
  data_factory_id = azurerm_data_factory.adf.id

  activities_json = jsonencode([
    {
      name = "copia_vendas"
      type = "Copy"
      inputs = [
        { referenceName = azurerm_data_factory_custom_dataset.origem.name, type = "DatasetReference" }
      ]
      outputs = [
        { referenceName = azurerm_data_factory_custom_dataset.destino.name, type = "DatasetReference" }
      ]
      typeProperties = {
        source = {
          type          = "BinarySource"
          storeSettings = { type = "HttpReadSettings", requestMethod = "GET" }
        }
        sink = {
          type          = "BinarySink"
          storeSettings = { type = "AzureBlobFSWriteSettings" }
        }
      }
    }
  ])
}
