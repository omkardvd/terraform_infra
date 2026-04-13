###############################################################
# terraform-root/backend.tf
# Partial backend — supply the rest via -backend-config
# e.g. terraform init -backend-config=environments/dev/backend.hcl
###############################################################

terraform {
  backend "s3" {}
}
