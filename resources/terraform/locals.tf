locals {
  bucket_name = "${var.project_name}-${var.environment}-${var.bucket_suffix}"
  
  common_tags = {
    Environment = var.environment
    Project     = var.project_name
    ManagedBy   = "Terraform"
  }
}
