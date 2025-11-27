provider "azurerm" {
  # Configuration options
  subscription_id = "62cdd463-fc5c-4eb4-9a1a-139e02f0e84e"
  features {}
}

resource "azurerm_resource_group" "rg_terraform" {
  name     = "Recursos_marco_CV"
  location = "East US"
  tags = {
    propietario = "marco"
    desplegado_desde = "terraform"
  }
}

resource "azurerm_virtual_network" "vnet_terraform" {
  name                = "vnet_marco"
  location            = azurerm_resource_group.rg_terraform.location
  resource_group_name = azurerm_resource_group.rg_terraform.name
  address_space       = ["10.0.0.0/16"]
  tags = {
    propietario = "marco"
    desplegado_desde = "terraform"
  }
}



resource "azurerm_subnet" "subnet_terraform" {
  name                 = "subnet_marco"
  resource_group_name  = azurerm_resource_group.rg_terraform.name
  virtual_network_name = azurerm_virtual_network.vnet_terraform.name
  address_prefixes     = ["10.0.1.0/24"]
}






resource "azurerm_network_security_group" "security_marco" {
  name                = "acceptanceTestSecurityGroup1"
  location            = azurerm_resource_group.rg_terraform.location
  resource_group_name = azurerm_resource_group.rg_terraform.name

  security_rule {
    name                       = var.rule_name
    priority                   = var.rule_priority
    direction                  = var.rule_direction
    access                     = var.rule_access
    protocol                   = var.rule_protocol
    source_port_range          = var.rule_source_port_range
    destination_port_range     = var.rule_destination_port_range
    source_address_prefix      = var.rule_source_address_prefix
    destination_address_prefix = var.rule_destination_address_prefix
  }

  tags = {
    environment = "Production"
  }
}




/*resource "azurerm_subnet" "subnet_2_terraform" {
  name                = "${var.subnet_prefix}-2"
  resource_group_name            = azurerm_resource_group.rg_terraform.name
  virtual_network_name = azurerm_resource_group.rg_terraform.name
  address_prefixes = [var.segmento_subnets[1]]
}*/



