terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.43.0"
    }
  }
}

provider "aws" {
  # Configuration options
  default_tags {
    tags = {
      Environment = "Production"
      Project     = "Terraform"
      Owner       = "Jean Reyes"
      CreatedBy   = "Jean"
    }
  }
}