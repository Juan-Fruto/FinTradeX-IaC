output "fargate_sg_id" {
  description = "ID of the security group for Fargate instances, allowing access to RDS and public API"
  value       = aws_security_group.fargate_instance_sg.id
}

output "rds_sg_id" {
  description = "ID of the security group for RDS - MySQL"
  value       = aws_security_group.rds_sg.id
}
