variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "public_subnets" {
  type        = list(string)
  description = "Public subnet IDs"
}

variable "private_subnets" {
  type        = list(string)
  description = "Private subnet IDs"
}

variable "public_sg_id" {
  type        = string
  description = "Public EC2 security group ID"
}

variable "private_sg_id" {
  type        = string
  description = "Private EC2 security group ID"
}

variable "ami_id" {
  type        = string
  description = "AMI ID"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
}

variable "key_name" {
  type        = string
  description = "SSH key pair name"
}

variable "tags" {
  type        = map(string)
  description = "Common tags"
}

variable "db_user" {
  type        = string
  default     = "admin"
  description = "Database user"
}

variable "db_password" {
  type        = string
  default     = "Test12345679"
  description = "Database password"
}

variable "db_name" {
  type        = string
  default     = "testdb"
  description = "Database name"
}

variable "db_host" {
  type = string
}



