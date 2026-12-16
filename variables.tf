variable "data_share_dataset_kusto_databases" {
  description = <<EOT
Map of data_share_dataset_kusto_databases, attributes below
Required:
    - kusto_database_id
    - name
    - share_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    kusto_database_id = string
    name              = string
    share_id          = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_share_dataset_kusto_databases : (
        can(regex("^[\\w-]{2,90}$", v.name))
      )
    ])
    error_message = "Dataset name can only contain number, letters, - and _, and must be between 2 and 90 characters long."
  }
  validation {
    condition = alltrue([
      for k, v in var.data_share_dataset_kusto_databases : (
        can(regex("^(/[^/]+/[^/]+)+$", v.share_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_share_dataset_kusto_databases : (
        can(regex("^(/[^/]+/[^/]+)+$", v.kusto_database_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

