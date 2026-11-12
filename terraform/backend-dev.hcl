# Development backend config. Usage:
#   terraform init -reconfigure -backend-config=backend-dev.hcl -backend-config="bucket=$TF_STATE_BUCKET"
key = "dev/terraform.tfstate"
