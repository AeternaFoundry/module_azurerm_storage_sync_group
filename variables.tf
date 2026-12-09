variable "storage_sync_groups" {
  description = <<EOT
Map of storage_sync_groups, attributes below
Required:
    - name
    - storage_sync_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name            = string
    storage_sync_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_sync_groups : (
        can(regex("^[0-9a-zA-Z-_. ]*[0-9a-zA-Z-_]$", v.name))
      )
    ])
    error_message = "can only consist of letters, numbers, spaces, and any of the following characters: '.-_' and that does not end with characters: '. '"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

