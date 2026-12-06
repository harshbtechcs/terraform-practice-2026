

terraform {
  backend "s3" {
    bucket       = "terraform-state-harsh-2026-84721"
    key          = "terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true

    assume_role = {
      role_arn = "arn:aws:iam::330907589279:role/STS-Demo-Role"
    }
  }
}

