module "cart" {
  source                = "https://DevOps-Batches@dev.azure.com/DevOps-Batches/DevOps57/_git/terraform-mutable//app-components"
  INSTANCE_TYPE         = var.INSTANCE_TYPE
  SPOT_INSTANCE_COUNT   = var.SPOT_INSTANCE_COUNT
  OD_INSTANCE_COUNT     = var.OD_INSTANCE_COUNT
}
