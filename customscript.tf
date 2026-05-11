resource "azurerm_storage_account" "appstore4000099349" {
  name                     = "appstore4000099349"
  resource_group_name      = azurerm_resource_group.appgrp.name
  location                 = azurerm_resource_group.appgrp.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
}

resource "azurerm_storage_container" "scripts" {
  name                  = "scripts"
  storage_account_name  = azurerm_storage_account.appstore4000099349.name
  container_access_type = "blob"
}

resource "azurerm_storage_blob" "IISConfig" {
  name                   = "IIS.ps1"
  storage_account_name   = azurerm_storage_account.appstore4000099349.name
  storage_container_name = azurerm_storage_container.scripts.name
  type                   = "Block"
  source                 = "IIS.ps1"
}

resource "azurerm_virtual_machine_extension" "vmextension" {
  name                 = "vmextension"
  virtual_machine_id   = azurerm_windows_virtual_machine.webvm.id
  publisher            = "Microsoft.Compute"
  type                 = "CustomScriptExtension"
  type_handler_version = "1.10"

  settings = <<SETTINGS
{
  "fileUris": ["https://${azurerm_storage_account.appstore4000099349.name}.blob.core.windows.net/scripts/IIS.ps1"],
  "commandToExecute": "powershell -ExecutionPolicy Unrestricted -file IIS.ps1"
}
SETTINGS
}
