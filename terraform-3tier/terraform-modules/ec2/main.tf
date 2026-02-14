# --------------------------
# Public EC2 (Frontend)
# --------------------------
# variable "private_instance_private_ip" {
#   type = string
# }

resource "aws_instance" "public_ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.public_subnets[0]
  vpc_security_group_ids = [var.public_sg_id]
  key_name               = var.key_name
  user_data              = file("${path.module}/userdata/frontend.sh")
  # user_data = templatefile("${path.module}/userdata/frontend.sh", {
  #   BACKEND_PRIVATE_IP = var.private_instance_private_ip
  # })

  tags = merge(var.tags, {
    Name = "frontend-public-ec2"
    Tier = "frontend"
  })
}

# --------------------------
# Private EC2 (Backend)
# --------------------------
resource "aws_instance" "private_ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.private_subnets[0]
  vpc_security_group_ids = [var.private_sg_id]
  key_name               = var.key_name
  # user_data              = file("${path.module}/userdata/backend.sh")
  user_data = templatefile("${path.module}/userdata/backend.sh", {
    DB_HOST     = var.db_host
    DB_USER     = var.db_user
    DB_PASSWORD = var.db_password
    DB_NAME     = var.db_name
  })

  tags = merge(var.tags, {
    Name = "backend-private-ec2"
    Tier = "backend"
  })
}
