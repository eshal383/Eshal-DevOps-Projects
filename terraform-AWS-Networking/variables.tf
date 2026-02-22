variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "s3_bucket" {
  type    = string
  default = "terraform-state-eshal"
}

variable "dynamodb_table" {
  type    = string
  default = "terraform-locks"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

variable "bastion_key_name" {
  type    = string
  default = "bastion-key"
}

variable "instance_ami" {
  type    = string
  default = "ami-0dba2cb6798deb6d8" # change to valid AMI in your region
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}
