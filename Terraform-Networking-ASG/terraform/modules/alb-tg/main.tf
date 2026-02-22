resource "aws_lb" "this" {
  name               = "asg-alb"
  load_balancer_type = "application"
  subnets            = var.private_subnet_ids
  
  security_groups    = var.alb_sg_ids
}

resource "aws_lb_target_group" "tg" {
  name     = "asg-tg"
  port     = 8080
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path                = "/health"
    protocol            = "HTTP"
    healthy_threshold   = 2
    unhealthy_threshold = 2
    interval            = 30
    timeout             = 5
  }
}

resource "aws_lb_listener" "alb_listener" {
  load_balancer_arn = aws_lb.this.arn
  port              = 8080
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}
