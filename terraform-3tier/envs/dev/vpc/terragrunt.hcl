terraform {
  source = "../../../terraform-modules/vpc"
}

include {
  path = find_in_parent_folders()
}

inputs = {
  vpc_cidr = "10.0.0.0/16"

  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  private_subnets = [
    "10.0.11.0/24",
    "10.0.12.0/24"
  ]

  availability_zones = [
    "ap-south-1a",
    "ap-south-1b"
  ]

  tags = {
    Project     = "3-tier-architecture"
    Environment = "dev"
    ManagedBy   = "Terragrunt"
  }
}
