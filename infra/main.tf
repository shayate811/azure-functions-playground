resource "azurerm_resource_group" "main" {
  name     = "rg-functions-playground"
  location = "japaneast"
}

resource "azurerm_storage_account" "main" {
  name                     = "sthayatefuncplayground01"
  resource_group_name      = azurerm_resource_group.main.name
  location                 = azurerm_resource_group.main.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  allow_nested_items_to_be_public = false
}

resource "azurerm_storage_container" "deployment" {
  name                  = "deploymentpackage"
  storage_account_id    = azurerm_storage_account.main.id
  container_access_type = "private"
}

# Flex Consumption は SKU "FC1"、Linux のみ。1プランにつき1アプリ。
resource "azurerm_service_plan" "main" {
  name                = "asp-functions-playground"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  os_type             = "Linux"
  sku_name            = "FC1"
}

resource "azurerm_function_app_flex_consumption" "main" {
  # ホスト名になるのでグローバルで一意。32文字以内推奨。
  name                = "func-hayate-playground-01"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  service_plan_id     = azurerm_service_plan.main.id

  # デプロイパッケージ置き場（既存のコンテナを使う）
  storage_container_type     = "blobContainer"
  storage_container_endpoint = "${azurerm_storage_account.main.primary_blob_endpoint}${azurerm_storage_container.deployment.name}"

  # v0.1 は接続文字列で最小構成。v0.4 で SystemAssignedIdentity + RBAC に置き換える。
  storage_authentication_type = "StorageAccountConnectionString"
  storage_access_key          = azurerm_storage_account.main.primary_access_key

  runtime_name    = "python"
  runtime_version = "3.12"

  # コストと暴走の上限。512MB は Python の Hello World には十分。
  instance_memory_in_mb  = 512
  maximum_instance_count = 40

  https_only = true

  site_config {}
}
