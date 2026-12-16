variable "api_management_subscription_lookup" {
  description = <<EOT
Map of api_management_subscription_lookup, attributes below
Required:
    - api_management_id
    - subscription_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    api_management_id = string
    subscription_id   = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscription_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.api_management_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscription_lookup : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.subscription_id))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
}

