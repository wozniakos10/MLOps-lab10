# providers.tf

terraform {
  # Note here that required_version is declared differently.
  # It means that the required version of Terraform is >=1.0 and <2.0.
  required_version = "~> 1.0"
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

  # configure remote backend
  backend "s3" {
    region = "us-east-1"
    bucket = "mlops-lab-10-terraform-state-bucket"
    key    = "exercise-2/terraform.tfstate"
  }
}

# default provider configuration
provider "aws" {
  region = var.regions[0]
}

# provider alias with another region
provider "aws" {
  alias  = "us-west-2"
  region = var.regions[1]
}
