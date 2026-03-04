data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "fargate_instance_sg" {
  name        = "fargate-instance-sg"
  description = "Security group for public Fargate instances"
  vpc_id      = data.aws_vpc.default.id
}

# RDS Security Group allowing MySQL from Fargate SG
resource "aws_security_group" "rds_sg" {
  name        = "fintradex-rds-sg"
  description = "Allow MySQL from Fargate user service"
  vpc_id      = data.aws_vpc.default.id
}

