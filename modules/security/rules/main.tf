# Fargate rules

resource "aws_security_group_rule" "allow_api_inbound" {
  type        = "ingress"
  from_port   = 8082
  to_port     = 8082
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]

  description = "ingress rule for the public REST API"

  security_group_id = var.fargate_sg_id
}

resource "aws_security_group_rule" "allow_all_outbound" {
  type        = "egress"
  from_port   = 0
  to_port     = 0
  protocol    = "-1"
  cidr_blocks = ["0.0.0.0/0"]

  description = "allow all outbound traffic for the public REST API"

  security_group_id = var.fargate_sg_id
}

# RDS rules

resource "aws_security_group_rule" "rds_ingress_mysql" {
  type                     = "ingress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  source_security_group_id = var.fargate_sg_id
  security_group_id        = var.rds_sg_id
}

resource "aws_security_group_rule" "rds_ingress_cidr" {
  type        = "ingress"
  from_port   = 3306
  to_port     = 3306
  protocol    = "tcp"
  cidr_blocks = [var.allowed_cidr]
  description = "allow MySQL access from configured CIDR"

  security_group_id = var.rds_sg_id
}

resource "aws_security_group_rule" "rds_all_outbound" {
  type        = "egress"
  from_port   = 0
  to_port     = 0
  protocol    = "-1"
  cidr_blocks = ["0.0.0.0/0"]

  security_group_id = var.rds_sg_id
}