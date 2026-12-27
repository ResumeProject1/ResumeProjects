output "private1_subnet_id" {
  description = "private subnet id"
  value       = aws_subnet.private1.id
}

output "private2_subnet_id" {
  description = "private subnet id"
  value       = aws_subnet.private2.id
}

output "public1_subnet_id" {
  description = "public subnet id"
  value       = aws_subnet.public1.id
}

output "public2_subnet_id" {
  description = "public subnet id"
  value       = aws_subnet.public2.id
}

output "vpc_main_id" {
  description = "my vpc main id output"
  value       = aws_vpc.main.id
}
