variable "aws_security_group_ec2_web_sg" {
  description = "EC2 web server security group"
  type        = string
}
variable "public1_subnet_id" {
  type = string
}

variable "public2_subnet_id" {
  type = string
}

variable "private1_subnet_id" {
  type = string
}

variable "private2_subnet_id" {
  type = string
}

variable "aws_lb_application_target_group_id" {
description = "ALB HTTP target group ARN for web tier"
type        = string
}

variable "aws_lb_network_target_group_id" {
description = "NLB TCP target group ARN for app tier"
type        = string
}
variable "key_pair" {
  description = "Lunch Template key type"
  type = string
  
}