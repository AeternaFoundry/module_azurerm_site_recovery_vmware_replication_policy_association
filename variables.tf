variable "site_recovery_vmware_replication_policy_associations" {
  description = <<EOT
Map of site_recovery_vmware_replication_policy_associations, attributes below
Required:
    - name
    - policy_id
    - recovery_vault_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name              = string
    policy_id         = string
    recovery_vault_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_vmware_replication_policy_associations : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

