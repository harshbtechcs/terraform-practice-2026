




resource "aws_s3_bucket" "terraform_state" {
  bucket = "terraform-state-harsh-2026-84721"

  tags = {
    Name        = "Terraform Remote State"
    Environment = "Management"
    Project     = "Terraform Workspace Practice"
  }
}
