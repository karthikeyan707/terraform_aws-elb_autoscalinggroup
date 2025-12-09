resource "aws_autoscaling_group" "auto_scaling" {
  name = "tata_as"
  launch_template {
    id      = aws_launch_template.lt.id
    version = "$Latest"
  }
  vpc_zone_identifier = aws_subnet.subnet[*].id

  max_size         = 4
  min_size         = 2
  desired_capacity = 2

  tag {
    key                 = "Name"
    propagate_at_launch = true
    value               = "tata_ag"
  }
}

resource "aws_autoscaling_policy" "ag_policy" {
  autoscaling_group_name = aws_autoscaling_group.auto_scaling.id
  name                   = "Ec2_scaling"
  policy_type            = "TargetTrackingScaling"
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 80
  }
}

resource "aws_autoscaling_attachment" "ag_attachment" {
  autoscaling_group_name = aws_autoscaling_group.auto_scaling.id
  elb                    = aws_elb.elb.id
}
