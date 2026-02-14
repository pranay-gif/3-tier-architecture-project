terraform {
  source = "../../../terraform-modules/security-groups"
}

include {
  path = find_in_parent_folders()
}

# Dependency on VPC module
dependency "vpc" {
  config_path = "../vpc"
}

inputs = {
  vpc_id = dependency.vpc.outputs.vpc_id

  # Replace with YOUR public IP for SSH (recommended)
  # Example: "203.0.113.25/32"
  allowed_ssh_cidr = "103.175.169.46/32"

  tags = {
    Project     = "3-tier-architecture"
    Environment = "dev"
    ManagedBy   = "Terragrunt"
  }
}
