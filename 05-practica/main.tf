resource "azurerm_resource_group" "terraform_rg" {
    name = "marco-rg"
    location = var.location

}

module "vnet" {
    source = "Azure/vnet/azurerm"
    version = "5.0.1"
    resource_group_name = azurerm_resource_group.terraform_rg.name
    vnet_location = var.location
    subnet_names = ["subnetA", "subnetB"]
    subnet_prefixes = ["10.0.10.0/24", "10.0.20.0/24"]
    vnet_name = "marco-vnet"
}

module "vnet-github" {
    source = "github.com/Azure/terraform-azurerm-vnet"
    vnet_location = var.location
    resource_group_name = azurerm_resource_group.terraform_rg.name
}