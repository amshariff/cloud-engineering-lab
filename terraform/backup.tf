resource "azurerm_recovery_services_vault" "platform" {
  name                = "rsv-platform-${var.environment}"
  location            = var.location
  resource_group_name = azurerm_resource_group.platform.name
  sku                 = "Standard"
  tags                = var.default_tags
}
