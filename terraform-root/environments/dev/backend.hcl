# environments/dev/backend.hcl
# Usage: terraform init -backend-config=environments/dev/backend.hcl

bucket         = "my-terraform-state-bucket"
key            = "dev/terraform.tfstate"
region         = "us-east-1"
dynamodb_table = "terraform-state-lock"
encrypt        = true
