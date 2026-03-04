variable "allowed_cidr" {
  type        = string
  description = "allow CIDR block to access RDS from outside of vpc."
  default     = "0.0.0.0/0"
}