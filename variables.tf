variable "source_control_token_lookup" {
  description = <<EOT
Map of source_control_token_lookup, attributes below
Required:
    - type
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    type = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.source_control_token_lookup : (
        contains(["Bitbucket", "Dropbox", "GitHub", "OneDrive"], v.type)
      )
    ])
    error_message = "must be one of: \"Bitbucket\", \"Dropbox\", \"GitHub\", \"OneDrive\""
  }
}

