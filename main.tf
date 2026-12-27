provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr_block              = var.vpc_cidr_block
  public1_subnet_cidr_block   = var.public1_subnet_cidr_block
  public1_availability_zone   = var.public1_availability_zone
  public2_subnet_cidr_block   = var.public2_subnet_cidr_block
  public2_availability_zone   = var.public2_availability_zone
  private1_subnet_cidr_block  = var.private1_subnet_cidr_block
  private1_availability_zone  = var.private1_availability_zone
  private2_subnet_cidr_block  = var.private2_subnet_cidr_block
  private2_availability_zone  = var.private2_availability_zone
}

module "Security_Groups" {
  source = "./modules/Security_Groups"

  vpc_main_id   = module.vpc.vpc_main_id
  ssh_public_ip = var.ssh_public_ip # ✅ ADDED!
}

module "LBs" {
  source = "./modules/LBs"

  vpc_main_id              = module.vpc.vpc_main_id
  public1_subnet_id        = module.vpc.public1_subnet_id
  public2_subnet_id        = module.vpc.public2_subnet_id
  private1_subnet_id       = module.vpc.private1_subnet_id
  private2_subnet_id       = module.vpc.private2_subnet_id
  aws_security_group_lb_sg = module.Security_Groups.aws_security_group_lb_sg
}

module "EC2" {
  source = "./modules/EC2"

  aws_security_group_ec2_web_sg        = module.Security_Groups.aws_security_group_ec2_web_sg
  public1_subnet_id                    = module.vpc.public1_subnet_id
  public2_subnet_id                    = module.vpc.public2_subnet_id
  private1_subnet_id                   = module.vpc.private1_subnet_id
  private2_subnet_id                   = module.vpc.private2_subnet_id
  aws_lb_application_target_group_id   = module.LBs.aws_lb_application_target_group_id
  aws_lb_network_target_group_id      = module.LBs.aws_lb_network_target_group_id
  key_pair = var.key_pair
}

resource "aws_dynamodb_table" "terraform_lock" {
  name         = "terraform_lock"
  hash_key     = "LockID"
  billing_mode = "PAY_PER_REQUEST"

  attribute {
    name = "LockID"
    type = "S"
  }
}

terraform {
  backend "s3" {
    bucket       = "iamyekinniyayaisaiah"
    region       = "us-east-1"
    key          = "backend/terraform.tfstate"
    use_lockfile = true
  }
}
