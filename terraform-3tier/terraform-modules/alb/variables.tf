variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnets" {
  description = "Public subnet IDs"
  type        = list(string)
}

variable "alb_sg_id" {
  description = "Security group ID for ALB"
  type        = string
}

variable "target_instance_id" {
  description = "Public EC2 instance ID to attach to ALB"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
}
