# --------------------------
# DB Subnet Group
# --------------------------
resource "aws_db_subnet_group" "this" {
  name       = "three-tier-db-subnet-group"
  subnet_ids = var.private_subnets

  tags = merge(var.tags, {
    Name = "3tier-db-subnet-group"
  })
}

# --------------------------
# RDS MySQL Instance
# --------------------------
resource "aws_db_instance" "this" {
  identifier        = "three-tier-mysql-db"
  engine            = "mysql"
  engine_version    = var.db_engine_version
  instance_class    = var.db_instance_class
  allocated_storage = 20
  storage_type      = "gp2"

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [var.rds_sg_id]

  publicly_accessible = false
  skip_final_snapshot = true
  deletion_protection = false
  multi_az            = false

  tags = merge(var.tags, {
    Name = "3tier-mysql"
    Tier = "database"
  })
}
