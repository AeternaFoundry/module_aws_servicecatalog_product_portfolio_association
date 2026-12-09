resource "aws_servicecatalog_product_portfolio_association" "servicecatalog_product_portfolio_associations" {
  for_each = var.servicecatalog_product_portfolio_associations

  portfolio_id        = each.value.portfolio_id
  product_id          = each.value.product_id
  accept_language     = each.value.accept_language
  region              = each.value.region
  source_portfolio_id = each.value.source_portfolio_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

