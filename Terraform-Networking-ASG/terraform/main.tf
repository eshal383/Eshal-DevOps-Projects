module "networking" {
  source               = "./modules/networking"
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs   = var.private_subnet_cidrs
  private_subnet_AZs   = var.private_subnet_AZs
}

module "LT" {
  source             = "./modules/LT"
  instance_type      = var.instance_type
  security_group_ids = [aws_security_group.ec2_sg.id]
  account_id         =  var.account_id
}

module "alb_tg" {
  source             = "./modules/alb-tg"
  vpc_id             = module.networking.vpc_id
  private_subnet_ids = module.networking.private_subnet_ids
  alb_sg_ids         = [aws_security_group.alb_sg.id]
}

resource "aws_security_group" "alb_sg" {
  vpc_id = module.networking.vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "ec2_sg" {
  vpc_id = module.networking.vpc_id

  ingress {
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

module "asg" {
  source                = "./modules/asg"
  launch_template_id    = module.LT.launch_template_id
  private_subnet_ids    = module.networking.private_subnet_ids
  target_group_arns     = [module.alb_tg.target_group_arn]
  desired_capacity      = var.desired_capacity
  min_size              = var.min_size
  max_size              = var.max_size
}
