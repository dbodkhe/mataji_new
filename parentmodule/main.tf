module "rgs" {
  source = "../childmodules/rg"
  rgsforvnet = {
    rg1 = {
      name     = "rg-mataji"
      location = "centralindia"
    }
  }

}

module "vnets" {
  depends_on = [module.rgs]
  source     = "../childmodules/vnet"
  vnet_new = {
    vnet1 = {
      name                = "vnet-mataji"
      location            = "centralindia"
      resource_group_name = "rg-mataji"
      address_space       = ["10.0.0.0/16"]
    }
  }


}
module "subnet" {
  depends_on = [module.vnets]
  source     = "../childmodules/subnet"
  subnets = {
    subnet1 = {
      name                 = "frontend"
      virtual_network_name = "vnet-mataji"
      resource_group_name  = "rg-mataji"
      address_prefixes     = ["10.0.2.0/24"]
    }
    subnet2 = {
      name                 = "backend"
      virtual_network_name = "vnet-mataji"
      resource_group_name  = "rg-mataji"
      address_prefixes     = ["10.0.1.0/24"]

    }

  }

}