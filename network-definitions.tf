variable "net_configs" {
  description = "network configs list"
  default     = []
  type = list(object({
    zones = optional(list(object({
      id  = string
      mtu = optional(number)
    })))
    vnets = optional(list(object({
      id   = string
      zone = string
    })))
    subnets = optional(list(object({
      cidr    = string
      vnet    = string
      gateway = string
    })))
    security_groups = optional(list(object({
      name    = string
      comment = optional(string)
      deploy  = optional(bool, true)
      rules = list(object({
        action         = optional(string)
        comment        = optional(string)
        dest           = optional(string)
        dport          = optional(string)
        enabled        = optional(bool)
        iface          = optional(string)
        log            = optional(string)
        macro          = optional(string)
        proto          = optional(string)
        security_group = optional(string)
        source         = optional(string)
        sport          = optional(string)
        type           = optional(string)
      }))
    })))
  }))
}


# variable "net_zones" {
#   description = "zones list"
#   default     = []
#   type = list(object({
#     id  = string
#     mtu = optional(number)
#   }))
# }

# variable "net_vnets" {
#   description = "vnets list"
#   default     = []
#   type = list(object({
#     id   = string
#     zone = string
#   }))
# }

# variable "net_subnets" {
#   description = "vnets list"
#   default     = []
#   type = list(object({
#     cidr    = string
#     vnet    = string
#     gateway = string
#   }))
# }

# variable "net_security_groups" {
#   description = "List of Security groups"
#   default     = []
#   type = list(object({
#     name    = string
#     comment = optional(string)
#     deploy  = optional(bool, true)
#     rules = list(object({
#       action         = optional(string)
#       comment        = optional(string)
#       dest           = optional(string)
#       dport          = optional(string)
#       enabled        = optional(bool)
#       iface          = optional(string)
#       log            = optional(string)
#       macro          = optional(string)
#       proto          = optional(string)
#       security_group = optional(string)
#       source         = optional(string)
#       sport          = optional(string)
#       type           = optional(string)
#     }))
#   }))
# }

# output "net_zones" {
#   value = var.net_zones
# }