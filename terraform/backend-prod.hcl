# Production backend config. Usage:
#   terraform init -reconfigure -backend-config=backend-prod.hcl -backend-config="bucket=$TF_STATE_BUCKET"
key = "prod/terraform.tfstate"
