provider "aws" {
  region = "ap-southeast-2"

  assume_role {
    role_arn = "arn:aws:iam::330907589279:role/STS-Demo-Role"
  }
}