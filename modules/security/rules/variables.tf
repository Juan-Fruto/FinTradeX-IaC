variable "fargate_sg_id" {
  description = "ID of the security group for Fargate instances"
  type        = string
}

variable "rds_sg_id" {
  description = "ID of the security group for RDS"
  type        = string
}

variable "allowed_cidr" {
  type        = string
  description = "CIDR permitido para acceder a RDS desde fuera. Cambiar por YOUR_IP/32 si es posible."
  default     = "0.0.0.0/0"
}