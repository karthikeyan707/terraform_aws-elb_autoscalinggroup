resource "aws_elb" "elb" {
  name            = var.elb_name
  subnets         = aws_subnet.subnet[*].id
  security_groups = aws_security_group.sg[*].id

  listener {
    instance_port     = 80
    instance_protocol = "http"
    lb_port           = 80
    lb_protocol       = "http"
  }

  health_check {
    healthy_threshold   = 5
    interval            = 10
    target              = "http:80/index.html"
    timeout             = 5
    unhealthy_threshold = 2
  }

  cross_zone_load_balancing   = true
  idle_timeout                = 300
  connection_draining         = true
  connection_draining_timeout = 300

  tags = {
    env = "dev"
  }
}

output "lb_dns_name" {
  value = aws_elb.elb.dns_name
}

