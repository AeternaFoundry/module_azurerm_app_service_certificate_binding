variable "app_service_certificate_bindings" {
  description = <<EOT
Map of app_service_certificate_bindings, attributes below
Required:
    - certificate_id
    - hostname_binding_id
    - ssl_state
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    certificate_id      = string
    hostname_binding_id = string
    ssl_state           = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.app_service_certificate_bindings : (
        can(regex("^(/[^/]+/[^/]+)+$", v.hostname_binding_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_certificate_bindings : (
        can(regex("^(/[^/]+/[^/]+)+$", v.certificate_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_certificate_bindings : (
        contains(["IpBasedEnabled", "SniEnabled"], v.ssl_state)
      )
    ])
    error_message = "must be one of: \"IpBasedEnabled\", \"SniEnabled\""
  }
}

