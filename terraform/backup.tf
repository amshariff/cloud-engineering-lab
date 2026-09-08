resource "azurerm_recovery_services_vault" "platform" {
  name                = "rsv-platform-${var.environment}"
  location            = var.location
  resource_group_name = azurerm_resource_group.platform.name
  sku                 = "Standard"
  tags                = var.default_tags
}

resource "azurerm_backup_policy_vm" "daily" {
  name                = "daily-vm-backup"
  resource_group_name = azurerm_resource_group.platform.name
  recovery_vault_name = azurerm_recovery_services_vault.platform.name

  backup {
    frequency = "Daily"
    time      = "23:00"
  }
}
