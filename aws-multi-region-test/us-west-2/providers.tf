# configure aws provider to establish a secure connection between terraform and aws
provider "aws" {
  region = var.region
  default_tags {
    tags = {
      Environment = terraform.workspace
      owner       = "#name-Infrastructure-team"
      Provisioned = "Terraform"
    }
  }
}

provider "aws" {
  alias  = "replica"
  region = "us-west-1"
  default_tags {
    tags = {
      Environment = terraform.workspace
      owner       = "#name-Infrastructure-team"
      Provisioned = "Terraform"
    }
  }
}

