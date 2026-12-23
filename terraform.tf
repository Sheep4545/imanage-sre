terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">= 1.10"

  # store state file in S3 bucket
  backend "s3" {
    bucket       = "imanage-tfstate"
    key          = "imanage-sre/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true # state locking
  }
}

