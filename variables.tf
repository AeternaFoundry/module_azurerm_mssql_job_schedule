variable "mssql_job_schedules" {
  description = <<EOT
Map of mssql_job_schedules, attributes below
Required:
    - job_id
    - type
Optional:
    - enabled
    - end_time
    - interval
    - start_time
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    job_id     = string
    type       = string
    enabled    = optional(bool)
    end_time   = optional(string)
    interval   = optional(string)
    start_time = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_schedules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.job_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_job_schedules : (
        contains(["Once", "Recurring"], v.type)
      )
    ])
    error_message = "must be one of: \"Once\", \"Recurring\""
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

