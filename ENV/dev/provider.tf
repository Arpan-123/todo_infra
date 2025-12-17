terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.51.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-pod1"
    storage_account_name = "stgdev2025"
    container_name       = "prodterraform"
    key                  = "prod.terraform.tfstate"
  }
}
provider "azurerm" {

  features {}
  subscription_id = "37fbe9f8-690c-443b-b8d1-2f87ffe51f4f"

}

