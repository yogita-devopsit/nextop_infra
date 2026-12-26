rgs = {
  rg1 = {
    name     = "rg-nextops"
    location = "centralindia"
  }

}
vnets = {
  vnet1 = {
    name                = "nextops_vnet"
    location            = "centralindia"
    resource_group_name = "rg-nextops"
    address_space       = ["10.220.0.0/16"]
    #dns_servers         = ["10.0.0.4", "10.0.0.5"]
  }
}
subnets = {
  snet1 = {
    name                 = "nextops-frontend-subnet"
    resource_group_name  = "rg-nextops"
    virtual_network_name = "nextops_vnet"
    address_prefixes     = ["10.220.1.0/24"]
  }
}
pips = {
  pip1 = {
    name                = "nextops-frontend-pip"
    resource_group_name = "rg-nextops"
    subnet_name         = "nextops-frontend-subnet"
    location            = "centralindia"
    allocation_method   = "Static"

    tags = {
      environment = "devlopment"
    }
  }
}
nsgs = {
  nsg1 = {
    name                = "nextops-frontend-nsg"
    location            = "centralindia"
    resource_group_name = "rg-nextops"
    subnet_name          = "nextops-frontend-subnet"
    virtual_network_name = "nextops_vnet"
  }
}

nics = {
  nic1 = {
    name                 = "nextops-frontend-nic"
    location             = "centralindia"
    resource_group_name  = "rg-nextops"
    virtual_network_name = "nextops_vnet"
    subnet_name          = "nextops-frontend-subnet"
    public_ip_name       = "nextops-frontend-pip"

  }
}
vms = {
  vm1 = {
    name                  = "nextops-frontend-vm"
    location              = "centralindia"
    resource_group_name   = "rg-nextops"
    virtual_network_name  = "nextops_vnet"
    subnet_name           = "nextops-frontend-subnet"
    nic_key               = "nic1"
    nsg_name              = "nextops-frontend-nsg"
    public_ip_name        = "nextops-frontend-pip"
    vm_size               = "Standard_DS1_v2"
    admin_username        = "yogitadevops"
    admin_password        = "yogita@123"
  }

}