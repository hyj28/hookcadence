terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }

  # Partial S3 backend: region and lock table here, state `key` per environment.
  #   terraform init -reconfigure -backend-config=backend-dev.hcl -backend-config="bucket=$TF_STATE_BUCKET"
  #   terraform init -reconfigure -backend-config=backend-prod.hcl -backend-config="bucket=$TF_STATE_BUCKET"
  # Never share one key between envs: dev and prod must not fight over state.
  backend "s3" {
    region         = "ap-south-2"
    encrypt        = true
    dynamodb_table = "terraform-locks-job-scheduler"
  }
}
