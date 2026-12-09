resource "azurerm_storage_sync_group" "storage_sync_groups" {
  for_each = var.storage_sync_groups

  name            = each.value.name
  storage_sync_id = each.value.storage_sync_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

