variable "name" { type = string }
variable "vpc_id" { type = string }
variable "subnet_id" { type = string }
variable "ami" { type = string }
variable "instance_type" { type = string }
variable "key_name" { type = string }
variable "associate_public_ip_address" { type = bool}

variable "allowed_ssh_cidrs" { type = list(string)  }
variable "allowed_ssh_from_sgs" { type = list(string) }

variable "instance_ami" {
  description = "AMI ID for EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "subnet_id" {
  description = "Subnet ID to launch EC2 instance in"
  type        = string
}

variable "public_ip" {
  description = "Assign public IP or not"
  type        = bool
  default     = true
}
