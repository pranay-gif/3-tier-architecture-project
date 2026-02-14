terraform {
  source = "../../../terraform-modules/ec2"
}

include {
  path = find_in_parent_folders()
}

# -----------------------------
# Dependencies
# -----------------------------
dependency "vpc" {
  config_path = "../vpc"
}

dependency "sg" {
  config_path = "../security-groups"
}

dependency "rds" {
  config_path = "../rds"
}




# dependency "ec2" {
#   config_path = "../ec2"
# }
# -----------------------------
# Inputs
# -----------------------------
inputs = {
  vpc_id = dependency.vpc.outputs.vpc_id

  public_subnets  = dependency.vpc.outputs.public_subnet_ids
  private_subnets = dependency.vpc.outputs.private_subnet_ids

  public_sg_id  = dependency.sg.outputs.public_sg_id
  private_sg_id = dependency.sg.outputs.private_sg_id
  # private_instance_private_ip = dependency.ec2.outputs.private_instance_private_ip
  db_host = dependency.rds.outputs.db_endpoint

  ami_id = "ami-019715e0d74f695be"

  instance_type = "t3.micro"


  key_name = "ec2-key"

  tags = {
    Project     = "3-tier-architecture"
    Environment = "dev"
    ManagedBy   = "Terragrunt"
  }
}
