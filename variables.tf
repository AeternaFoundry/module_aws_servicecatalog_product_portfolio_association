variable "servicecatalog_product_portfolio_associations" {
  description = <<EOT
Map of servicecatalog_product_portfolio_associations, attributes below
Required:
    - portfolio_id
    - product_id
Optional:
    - accept_language
    - region
    - source_portfolio_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    portfolio_id        = string
    product_id          = string
    accept_language     = optional(string)
    region              = optional(string)
    source_portfolio_id = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicecatalog_product_portfolio_associations : (
        v.accept_language == null || (contains(["en", "jp", "zh"], v.accept_language))
      )
    ])
    error_message = "must be one of: \"en\", \"jp\", \"zh\""
  }
}

