provider "azurerm" {
  features {}
}

module "resource_group" {
  source = "../modules/resource_group"
  name   = "rg-${var.env}"
  location = var.location
  tags = {
    env = var.env
    owner = "halim"
  }
}

module "network" {
  source         = "../modules/network"
  vnet_name      = "vnet-${var.env}"
  address_space  = ["10.0.0.0/16"]
  rg_name        = module.resource_group.name
  location       = var.location
  subnets = var.env == "prod" ? {
    web     = ["10.0.1.0/24"]
    backend = ["10.0.2.0/24"]
    db      = ["10.0.3.0/24"]
  } : {
    web     = ["10.0.1.0/24"]
    backend = ["10.0.2.0/24"]
  }
}
