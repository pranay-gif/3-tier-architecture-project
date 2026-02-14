terraform {
  source = "../../../terraform-modules/alb"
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

dependency "ec2" {
  config_path = "../ec2"
}

# -----------------------------
# Inputs
# -----------------------------
inputs = {
  vpc_id = dependency.vpc.outputs.vpc_id

  public_subnets = dependency.vpc.outputs.public_subnet_ids

  # Reuse public security group for ALB (HTTP from internet)
  alb_sg_id = dependency.sg.outputs.public_sg_id

  # Attach public EC2 (frontend) to ALB
  target_instance_id = dependency.ec2.outputs.public_instance_id

  tags = {
    Project     = "3-tier-architecture"
    Environment = "dev"
    ManagedBy   = "Terragrunt"
  }
}
