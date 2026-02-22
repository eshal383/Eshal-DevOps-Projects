variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type = string
}

variable "private_subnet_AZs" {
}


variable "private_subnet_cidrs" {
  type        = list(string)
  description = "Availability Zones for private subnets"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "desired_capacity" {
  type    = number
  default = 2
}

variable "max_size" {
  type    = number
  default = 2
}

variable "min_size" {
  type    = number
  default = 1
}

variable "alb_port" {
  type    = number
  default = 80
}

variable "app_port" {
  type    = number
  default = 8080
}

variable "account_id" {
  type        = string
}
