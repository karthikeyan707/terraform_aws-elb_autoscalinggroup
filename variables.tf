# VPC
variable "vpc_cidr" {
  default = "10.1.0.0/20"
}
variable "vpc_tag" {
  default = {
    Name = "new_vpc"
  }
}

# Subnets
variable "subnets_cidr" {
  type    = list(string)
  default = ["10.1.1.0/24", "10.1.2.0/24"]
}
variable "zone" {
  type    = list(string)
  default = ["us-west-2a", "us-west-2b"]
}
variable "elb_name" {
  default = "tfelb"
}

# Security Group
variable "sg_cidr" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}
variable "ports" {
  type    = list(number)
  default = ["22", "80"]
}

# Launch Template
variable "inst_type" {
  default = "t3.micro"
}