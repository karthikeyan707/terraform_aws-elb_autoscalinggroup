Terraform AWS Infrastructure: VPC, Load Balancer & Auto Scaling Group (HTTPD Web Service)

This Terraform project provisions a complete AWS infrastructure stack that deploys a highly available HTTP web service using Amazon VPC, Application Load Balancer (ALB), and an Auto Scaling Group (ASG) running HTTPD on EC2 instances.


✨ Features

Custom VPC
Public and private subnets
Internet Gateway
Route tables and associations

Security Groups
SG for ALB (allows inbound HTTP on port 80)
SG for EC2/ASG (allows inbound traffic only from ALB)

Elastic Load Balancer (ELB)
HTTP listener and instance 
Health checks

Auto Scaling Group
Launch Template that installs and runs httpd
Desired, min, and max capacity settings
Automatically registers instances with the ELB

User Data
#!/bin/bash
yum update -y
yum install -y httpd
systemctl enable httpd
systemctl start httpd
echo "Hi welcome to Terraform" | sudo tee /var/www/html/index.html
systemctl reload httpd

Installs Apache HTTPD and serves a simple webpage

📁 Project Structure
.
├── provider.tf
├── variables.tf
├── vpc.tf
├── sg.tf
├── elb.tf
├── autoscaling.tf
├── launchtemplate.tf
└── README.md


🚀 Prerequisites

Before running this project, ensure you have:
Terraform v1.0+
AWS CLI configured with valid credentials

IAM permissions to create:
VPC components
EC2 Instances
Auto Scaling Groups
Load Balancers
IAM roles (for EC2)

⚙️ Usage
1. Clone the Repository
git clone <your-repo-url>
cd <project-folder>

Terraform cmds:

1. Initialize Terraform
terraform init

2.format terraform code
Terraform fmt

3. Validate Configuration
terraform validate

4. Preview Infrastructure Changes
terraform plan -out lb_asg.tfplan

6. Deploy the Infrastructure
terraform apply lb_asg.tfplan -auto-approve


Type yes when prompted.


🌐 Accessing the Web Service
After provisioning, Terraform outputs the ALB DNS name:

lb_dns_name = http://<generated-alb-url>

Open it in a browser to access the HTTPD web page served from the Auto Scaling EC2 instances.


🧹 Destroying the Environment
To avoid ongoing AWS charges:

terraform destroy -auto-approve


📌 Notes

The architecture is highly available across multiple Availability Zones.
Auto Scaling will automatically replace unhealthy instances.
The ALB performs health checks to ensure reliable routing.

