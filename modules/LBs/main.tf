resource "aws_lb" "testpublic" {
  name               = "test-lb-tf-public"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.aws_security_group_lb_sg]
  subnets            = [var.public1_subnet_id, var.public2_subnet_id]

  enable_deletion_protection = false

  tags = {
    Environment = "production"
  }
}

resource "aws_lb" "testprivate" {
  name               = "test-lb-tf-private"
  internal           = true
  load_balancer_type = "network"
  subnets            = [var.private1_subnet_id, var.private2_subnet_id]

  enable_deletion_protection = false

  tags = {
    Environment = "production"
  }
}

resource "aws_lb_target_group" "application_target_group" {
  name     = "tf-application-lb-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_main_id
}

resource "aws_lb_target_group" "network_target_group" {
  name     = "tf-network-lb-tg"
  port     = 80
  protocol = "TCP"
  vpc_id   = var.vpc_main_id
}

resource "aws_lb_listener" "front_end" {
  load_balancer_arn = aws_lb.testpublic.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.application_target_group.arn
  }
}

resource "aws_lb_listener" "back_end" {
  load_balancer_arn = aws_lb.testprivate.arn
  port              = "80"
  protocol          = "TCP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.network_target_group.arn
  }
}
