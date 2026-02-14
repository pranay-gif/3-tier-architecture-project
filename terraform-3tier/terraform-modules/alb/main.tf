# --------------------------
# Application Load Balancer
# --------------------------
resource "aws_lb" "this" {
  name               = "3tier-alb"
  load_balancer_type = "application"
  internal           = false
  security_groups    = [var.alb_sg_id]
  subnets            = var.public_subnets

  tags = merge(var.tags, {
    Name = "3tier-alb"
  })
}

# --------------------------
# Target Group
# --------------------------
resource "aws_lb_target_group" "this" {
  name        = "3tier-tg"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id
  target_type = "instance"

  health_check {
    path                = "/"
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 5
    interval            = 30
    matcher             = "200-399"
  }

  tags = merge(var.tags, {
    Name = "3tier-target-group"
  })
}

# --------------------------
# Attach EC2 to Target Group
# --------------------------
resource "aws_lb_target_group_attachment" "this" {
  target_group_arn = aws_lb_target_group.this.arn
  target_id        = var.target_instance_id
  port             = 80
}

# --------------------------
# Listener
# --------------------------
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.this.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.this.arn
  }
}
