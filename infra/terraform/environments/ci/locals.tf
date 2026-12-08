
locals {
  name_prefix = "${lower(var.project_name)}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    Owner       = "Platform-Team"
    Component   = "CI"
  }
}
