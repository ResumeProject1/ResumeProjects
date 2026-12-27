variable "vpc_cidr_block" {
  description = "cidr block for my vpc"
  type        = string
}

variable "public1_subnet_cidr_block" {
  description = "cidr for my public subnet 1"
  type        = string
}

variable "public1_availability_zone" {
  description = "public1 availability_zone"
  type        = string
}

variable "public2_subnet_cidr_block" {
  description = "cidr for my public subnet 2"
  type        = string
}

variable "public2_availability_zone" {
  description = "public2 availability_zone"
  type        = string
}

variable "private1_subnet_cidr_block" {
  description = "cidr for my private subnet 1"
  type        = string
}

variable "private1_availability_zone" {
  description = "private1 availability_zone"
  type        = string
}

variable "private2_subnet_cidr_block" {
  description = "cidr for my private subnet 2"
  type        = string
}

variable "private2_availability_zone" {
  description = "private2 availability_zone"
  type        = string
}

variable "region" {
  description = "my region variable"
  type        = string
}

variable "ssh_public_ip" { # ✅ ADDED!
  description = "Your public IP CIDR"
  type        = string
}

variable "key_pair" {
    type = string
  
  
}