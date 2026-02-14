terraform {
  source = "../../../terraform-modules/rds"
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

# -----------------------------
# Inputs
# -----------------------------
inputs = {
  db_name     = "testdb"
  db_username = "admin"

  # ⚠️ Best practice: move this to env var or SSM later
  db_password = "Test12345679"

  db_instance_class = "db.t3.micro"
  db_engine_version = "8.0"

  private_subnets = dependency.vpc.outputs.private_subnet_ids
  rds_sg_id       = dependency.sg.outputs.rds_sg_id

  tags = {
    Project     = "3-tier-architecture"
    Environment = "dev"
    ManagedBy   = "Terragrunt"
  }
}
