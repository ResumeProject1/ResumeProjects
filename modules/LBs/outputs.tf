output "aws_lb_application_target_group_id" {
  description = "my target_group_id 1"
  value       = aws_lb_target_group.application_target_group.arn
}

output "aws_lb_network_target_group_id" {
  description = "my target_group_id"
  value       = aws_lb_target_group.network_target_group.arn
}
