resource "aws_launch_template" "lt" {
  name          = "as_lt"
  image_id      = "ami-02b297871a94f4b42"
  instance_type = var.inst_type
  key_name      = "venom-key"

  user_data = base64encode(<<EOF
#!/bin/bash
yum update -y
yum install -y httpd
systemctl enable httpd
systemctl start httpd
echo "Hi welcome to Terraform" | sudo tee /var/www/html/index.html
systemctl reload httpd
EOF
  )

  vpc_security_group_ids = aws_security_group.sg[*].id

  block_device_mappings {
    device_name = "/dev/xvda"
    ebs {
      volume_type           = "gp3"
      volume_size           = 8
      delete_on_termination = true
    }
  }
}
