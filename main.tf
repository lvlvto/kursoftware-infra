terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.0"
    }
  }

  required_version = ">= 1.9"
}

provider "azurerm" {
  features {}
}

provider "cloudflare" {
}

resource "azurerm_resource_group" "rg" {
  name     = local.rg_name
  location = local.localization
}

resource "azurerm_static_web_app" "webapp" {
  name                = local.webapp_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku_tier            = var.sku
  sku_size            = var.sku
}
