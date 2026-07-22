variable "net_configs" {
  description = "Security groups configs list"
  default     = []
  type = optional(list(object({
    name    = string
    comment = string
    rules = list(object({
      action  = string
      type    = string
      comment = optional(string)
      dest    = optional(string)
      dport   = optional(string)
      enabled = optional(bool)
      iface   = optional(string)
      log     = optional(string)
      macro   = optional(string)
      proto   = optional(string)
      source  = optional(string)
      sport   = optional(string)
    }))
  })))
}

output "net_configs" {
  value = var.net_configs
}