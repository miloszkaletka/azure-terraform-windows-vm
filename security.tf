data "azurerm_client_config" "current" {}

locals {
  key_vault_name = "appvault-${substr(replace(lower(data.azurerm_client_config.current.subscription_id), "-", ""), 0, 8)}"
}

resource "azurerm_key_vault" "appvault" {
  name                = local.key_vault_name
  resource_group_name = azurerm_resource_group.appgrp.name
  location            = azurerm_resource_group.appgrp.location
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"
}

resource "azurerm_key_vault_access_policy" "current_principal" {
  key_vault_id = azurerm_key_vault.appvault.id
  tenant_id    = data.azurerm_client_config.current.tenant_id
  object_id    = data.azurerm_client_config.current.object_id

  secret_permissions = [
    "Get",
    "Set",
    "Delete",
    "List",
    "Recover",
    "Purge",
  ]
}

resource "azurerm_key_vault_secret" "vmpassword" {
  name         = "vmpassword"
  value        = var.adminpassword
  key_vault_id = azurerm_key_vault.appvault.id

  depends_on = [
    azurerm_key_vault_access_policy.current_principal,
  ]
}
