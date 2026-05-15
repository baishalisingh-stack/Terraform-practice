# We strongly recommend using the required_providers block to set the
# Azure Provider source and version being used
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=2.99"
    }
  }

  backend "azurerm" {
    resource_group_name  = "newsraghu2_rg_joi_interview"
    storage_account_name = "newsraghu2sajoiinterview"
    container_name       = "newsraghu2terraformcontainerjoiinterview"
    key                  = "base/terraform.tfstate"
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}

}

data "azurerm_resource_group" "azure-resource" {
  name = "newsraghu2_rg_joi_interview"
}

