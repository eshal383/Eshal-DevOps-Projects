resource "aws_security_group" "this" {
  name = "${var.name}-sg"
  vpc_id = var.vpc_id

  dynamic "ingress" {
    for_each = var.allowed_ssh_cidrs
    content {
      from_port = 22
      to_port = 22
      protocol = "tcp"
      cidr_blocks = [ingress.value]
    }
  }

  dynamic "ingress" {
    for_each = var.allowed_ssh_from_sgs
    content {
      from_port = 22
      to_port = 22
      protocol = "tcp"

    }
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "this" {
  ami = var.ami
  instance_type = var.instance_type
  subnet_id = var.subnet_id
  key_name = var.key_name
  associate_public_ip_address = var.associate_public_ip_address

  vpc_security_group_ids = [aws_security_group.this.id]

  tags = {
    Name = var.name
  }
}

output "public_ip" {
  value = aws_instance.this.public_ip
  description = "Public IP (if assigned)"
}

output "private_ip" {
  value = aws_instance.this.private_ip
  description = "Private IP"
}

output "sg_id" {
  value = aws_security_group.this.id
}

resource "aws_instance" "this" {
  ami                    = var.instance_ami
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  associate_public_ip_address = var.public_ip

  tags = {
    Name = "EC2-${var.instance_type}"
  }
}
