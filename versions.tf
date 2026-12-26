terraform {
  required_version = ">= 1.11.0" # S3 state locking without DynamoDB

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # The same bucket as the network, with this part's own key.
  backend "s3" {
    bucket       = "group3-lab4-tfstate"
    key          = "monitoring/terraform.tfstate"
    region       = "eu-north-1"
    use_lockfile = true
  }
}
