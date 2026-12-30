
variable "environment" {
  description = "Environment name"
  type        = string
}

variable "private_dns_zones" {
  description = "Private DNS zone configuration"

  type = map(object({

    name                    = string
    resource_group_name     = string
    virtual_network_name    = string
    vnet_resource_group_name = string

    registration_enabled = optional(bool, false)

    tags = optional(map(string), {})

    timeouts = optional(object({
      create = optional(string, "30m")
      read   = optional(string, "5m")
      update = optional(string, "30m")
      delete = optional(string, "30m")
    }), {})
  }))
}
