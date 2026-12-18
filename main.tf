terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

# Las credenciales NO van en este archivo: el provider las toma del entorno de Azure.
provider "azurerm" {
  features {}
}

# 1. Grupo de recursos
resource "azurerm_resource_group" "rg" {
  name     = "gr-ucb-formula1"
  location = var.location
}

# 2. Cuenta de almacenamiento (capa RAW)
resource "azurerm_storage_account" "storage" {
  name                     = "stucbformula1${var.sufijo}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  min_tls_version          = "TLS1_2"
}

# Contenedor RAW donde viven los CSV originales
resource "azurerm_storage_container" "raw" {
  name                  = "raw"
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "private"
}

# 3. Servidor SQL en la misma region
resource "azurerm_mssql_server" "sql_server" {
  name                         = "sql-ucb-server-formula1-${var.sufijo}"
  resource_group_name          = azurerm_resource_group.rg.name
  location                     = azurerm_resource_group.rg.location
  version                      = "12.0"
  administrator_login          = "franklin"
  administrator_login_password = var.sql_admin_password
  minimum_tls_version          = "1.2"
}

# Permitir servicios de Azure (Data Factory)
resource "azurerm_mssql_firewall_rule" "allow_azure_services" {
  name             = "AllowAzureServices"
  server_id        = azurerm_mssql_server.sql_server.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}
