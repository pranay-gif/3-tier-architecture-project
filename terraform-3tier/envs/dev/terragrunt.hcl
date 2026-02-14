# -----------------------------
# Terraform settings
# -----------------------------
terraform {
  extra_arguments "common_vars" {
    commands = get_terraform_commands_that_need_vars()

    optional_var_files = [
      "${get_parent_terragrunt_dir()}/terraform.tfvars"
    ]
  }
}

# -----------------------------
# AWS Provider
# -----------------------------
generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite"
  contents  = <<EOF
provider "aws" {
  region = "ap-south-1"
}
EOF
}

# -----------------------------
# Remote State (S3 + DynamoDB)
# -----------------------------
# remote_state {
#   backend = "s3"
#   config = {
#     bucket         = "my-terraform-3tier-state-bucket"
#     key            = "${path_relative_to_include()}/terraform.tfstate"
#     region         = "ap-south-1"
#     dynamodb_table = "terraform-locks"
#     encrypt        = true
#   }
# }

# -----------------------------
# Common Inputs
# -----------------------------
inputs = {
  environment = "dev"
}
