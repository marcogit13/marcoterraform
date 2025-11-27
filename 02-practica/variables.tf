variable "rg_name" {
  description = "Nombre del grupo de recursos"
  type = string
  default = "Recursos_marco_Choque"
}

variable "ubicacion" {
  description = "Ubicacion de mis recursos"
  type = string
  default = "East US"
}

variable "vnet_name" {
  description = "Nombre de la Red Virtual"
  type = string
  default = "vnet_marco"
}


variable "subnet_name" {
  description = "Nombre de la subnet"
  type = string
  default = "subnet-1"
}

/*variable "segmento_vnet" {
  description = "Nombre de la subnet"
  type = string
  default = "subnet-1"
}*/




/*variable "segmento_vnet" {
  description = "Datos de la subnet"
  type = object({
    nombre     = string
    direccion  = string
    servicio   = string
  })

  default = {
    nombre    = var.subnet_name
    direccion = "10.0.1.0/24"
    servicio  = "backend"
  }
}

variable "tupla" {
    description = "Esto es una tupla"
    type = tuple([ string, number, bool ])
    default = [ "Esto es una cadena", 11, true ]
}*/




/*variable "security_rule" {
    description = "Esto es una tupla"
    type = string
    default = "variable"
}*/


variable "nsg_name" {
  type    = string
  default = "acceptanceTestSecurityGroup1"
}

variable "rule_name" {
  type    = string
  default = "prueba1"
}

variable "rule_priority" {
  type    = number
  default = 100
}

variable "rule_direction" {
  type    = string
  default = "Inbound"
}

variable "rule_access" {
  type    = string
  default = "Allow"
}

variable "rule_protocol" {
  type    = string
  default = "Tcp"
}

variable "rule_source_port_range" {
  type    = string
  default = "*"
}

variable "rule_destination_port_range" {
  type    = string
  default = "*"
}

variable "rule_source_address_prefix" {
  type    = string
  default = "*"
}

variable "rule_destination_address_prefix" {
  type    = string
  default = "*"
}



variable "subnet_prefix" {
  description = "Nombre de la subnet"
  type    = string
  default = "subnet"
}
