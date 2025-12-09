resource "aws_security_group" "sg" {
  vpc_id = aws_vpc.vpc.id
  name   = "tf_sg"

  ingress {
    to_port     = var.ports[0]
    from_port   = var.ports[0]
    protocol    = "tcp"
    cidr_blocks = var.sg_cidr
  }

  ingress {
    to_port     = var.ports[1]
    from_port   = var.ports[1]
    protocol    = "tcp"
    cidr_blocks = var.sg_cidr
  }

  egress {
    to_port     = 0
    from_port   = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    env = "dev"
  }
}