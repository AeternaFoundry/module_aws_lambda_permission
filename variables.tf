variable "lambda_permissions" {
  description = <<EOT
Map of lambda_permissions, attributes below
Required:
    - action
    - function_name
    - principal
Optional:
    - event_source_token
    - function_url_auth_type
    - invoked_via_function_url
    - principal_org_id
    - qualifier
    - region
    - source_account
    - source_arn
    - statement_id
    - statement_id_prefix
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    action                   = string
    function_name            = string
    principal                = string
    event_source_token       = optional(string)
    function_url_auth_type   = optional(string)
    invoked_via_function_url = optional(bool)
    principal_org_id         = optional(string)
    qualifier                = optional(string)
    region                   = optional(string)
    source_account           = optional(string)
    source_arn               = optional(string)
    statement_id             = optional(string)
    statement_id_prefix      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.lambda_permissions : (
        v.event_source_token == null || ((can(regex("^[0-9A-Za-z_.-]+$", v.event_source_token))) && (length(v.event_source_token) >= 1 && length(v.event_source_token) <= 256))
      )
    ])
    error_message = "all of: must contain alphanumeric, periods, underscores or dashes only; must be between 1 and 256 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.lambda_permissions : (
        (length(v.function_name) >= 1 && length(v.function_name) <= 140)
      )
    ])
    error_message = "all of: must be between 1 and 140 characters (1 further check(s) enforced by the provider, not mirrored here)"
  }
  validation {
    condition = alltrue([
      for k, v in var.lambda_permissions : (
        v.qualifier == null || ((can(regex("^[0-9A-Za-z_$-]+$", v.qualifier))) && (length(v.qualifier) >= 1 && length(v.qualifier) <= 128))
      )
    ])
    error_message = "all of: must contain alphanumeric, dollar signs, underscores or dashes only; must be between 1 and 128 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.lambda_permissions : (
        v.statement_id == null || ((can(regex("^[0-9A-Za-z_-]+$", v.statement_id))) && (length(v.statement_id) >= 1 && length(v.statement_id) <= 100))
      )
    ])
    error_message = "all of: must contain alphanumeric, underscores or dashes only; must be between 1 and 100 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.lambda_permissions : (
        v.statement_id_prefix == null || ((can(regex("^[0-9A-Za-z_-]+$", v.statement_id_prefix))) && (length(v.statement_id_prefix) >= 1 && length(v.statement_id_prefix) <= 100))
      )
    ])
    error_message = "all of: must contain alphanumeric, underscores or dashes only; must be between 1 and 100 characters"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

