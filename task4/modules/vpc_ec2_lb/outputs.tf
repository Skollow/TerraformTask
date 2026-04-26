output "ec2_public_ip" {
  description = "Use the ALB DNS name instead — ASG instances don't have a single public IP"
  value       = aws_lb.main.dns_name
}

output "alb_dns_name" {
  value = aws_lb.main.dns_name
}