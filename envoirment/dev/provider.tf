terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "sastate123"
    container_name       = "tfstate123"
    key                  = "infra.tfstate"
  }
}

provider "azurerm" {
  features {}
}