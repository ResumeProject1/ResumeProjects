output "aws_security_group_lb_sg" {
  description = "security groups for my project"
  value       = aws_security_group.lb_sg.id
}

output "aws_security_group_ec2_web_sg" {
  description = "EC2 web server security group"
  value       = aws_security_group.ec2_web.id
}

output "aws_security_group_aurora_db_sg" {
  description = "Aurora database security group"
  value       = aws_security_group.aurora_db.id
}
