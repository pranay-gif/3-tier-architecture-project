variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed for SSH (your IP)"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
}
