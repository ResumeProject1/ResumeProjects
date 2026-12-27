data "aws_ssm_parameter" "ami_id" {
  name = "ami_id"
}

resource "aws_launch_template" "foobar" {
  name_prefix            = "foobar"
  image_id               = data.aws_ssm_parameter.ami_id.value
  instance_type          = "t3.micro"
  key_name               = var.key_pair
  vpc_security_group_ids = [var.aws_security_group_ec2_web_sg]
}

resource "aws_autoscaling_group" "bar_public" {
  name                      = "foobar3-terraform-test"
  max_size                  = 4
  min_size                  = 2
  health_check_grace_period = 300
  health_check_type         = "ELB"
  desired_capacity          = 2
  force_delete              = true

  launch_template {
    id = aws_launch_template.foobar.id
  }

  vpc_zone_identifier = [var.public1_subnet_id, var.public2_subnet_id]
  target_group_arns   = [var.aws_lb_application_target_group_id]

  instance_maintenance_policy {
    min_healthy_percentage = 90
    max_healthy_percentage = 120
  }

  tag {
    key                 = "foo"
    value               = "bar"
    propagate_at_launch = true
  }

  timeouts {
    delete = "15m"
  }

  tag {
    key                 = "lorem"
    value               = "ipsum"
    propagate_at_launch = false
  }
}

resource "aws_autoscaling_group" "bar_private" {
  name                      = "foobar3-terraform-private"
  max_size                  = 4
  min_size                  = 2
  health_check_grace_period = 300
  health_check_type         = "ELB"
  desired_capacity          = 2
  force_delete              = true

  launch_template {
    id = aws_launch_template.foobar.id
  }

  vpc_zone_identifier = [var.private1_subnet_id, var.private2_subnet_id]
  target_group_arns   = [var.aws_lb_network_target_group_id]

  instance_maintenance_policy {
    min_healthy_percentage = 90
    max_healthy_percentage = 120
  }

  tag {
    key                 = "foo"
    value               = "bar"
    propagate_at_launch = true
  }

  timeouts {
    delete = "15m"
  }

  tag {
    key                 = "lorem"
    value               = "ipsum2"
    propagate_at_launch = false
  }
}
