locals {
  environment_config = {
    dev = {
      instance_type = "t3.micro"
    }

    stage = {
      instance_type = "t3.small"
    }

    prod = {
      instance_type = "t3.large"
    }
  }

  selected_instance_type = local.environment_config[terraform.workspace].instance_type
}

module "ec2" {
  source = "./modules/ec2"

  ami_id        = var.ami_id
  instance_type = local.selected_instance_type
  environment   = terraform.workspace
  instance_name = "${terraform.workspace}-server"
}