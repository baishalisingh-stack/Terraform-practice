terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "3.0.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "newsraghu2_rg_joi_interview"
    storage_account_name = "newsraghu2sajoiinterview"
    container_name       = "newsraghu2terraformcontainerjoiinterview"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}