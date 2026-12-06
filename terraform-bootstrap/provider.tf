
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.10.0"
}

provider "aws" {
  region = "ap-southeast-2"

   assume_role {
    role_arn = "arn:aws:iam::330907589279:role/STS-Demo-Role"
  }

}


