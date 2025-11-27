variable "rg_name" {
  description = "Este es el nombre del grupo de recursos"
  type        = string
  default     = "rg_terraform_marco"
}

variable "location" {
  description = "Lugar o Zona donde se desplegara mi infraestructura"
  type        = string
  default     = "East US"
}

variable "environment" {
  description = "Entorno en el que se trabajara"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Nombre_del_proyecto"
  type        = string
  default     = "Terraform_Course"
}






variable "vnet_name" {
  description = "Nombre de la Virtual Network existente"
  type        = string
  default     = "production"
}

variable "vnet_rg_name" {
  description = "Nombre del Resource Group donde está la VNet"
  type        = string
  default     = "networking"
}
