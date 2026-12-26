rg = {
  rg1 = {
    name     = "vivaan"
    location = "centralindia"
  }

  rg2 = {
    name     = "riddhish"
    location = "eastus"
  }
}

vnets = {
  vnet1 = {
    name                = "myvnet"
    resource_group_name = "vivaan"
    address_space       = ["10.0.0.0/16"]
    location            = "centralindia"

  }
}

subnets = {
  subnet1 = {
    name                 = "backend"
    virtual_network_name = "myvnet"
    resource_group_name  = "vivaan"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "frontend"
    virtual_network_name = "myvnet"
    resource_group_name  = "vivaan"
    address_prefixes     = ["10.0.2.0/24"]
  }
}