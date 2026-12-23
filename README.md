# imanage-sre

## Overview
Terraform code that creates an EC2 instance on AWS running Nginx. The web server is only reachable on port 80 from my IP. 

## What it Does
- Creates an EC2 instance using AMI Amazon Linux 2023 with instance type t3.micro
- EC2 instance contains a `user_data` script that installs and starts Nginx when instance first boots up
- Security group allows traffic from my IP into port 80 only and all outbound traffic
- Outputs server's public IP

## Prerequisites
- An AWS account with credentials configured
- Terraform installed on your machine

## How to Run
Update the `cidr_ipv4` argument in the ingress rule in `main.tf` to your own public IP. 

```
terraform init
terraform plan
terraform apply
```

Open `http://<server_ip>` in a browser to see the Nginx welcome page where `<server_ip>` is the output after running terraform apply.

## Clean Up 
```
terraform destroy
```

## Notes and Decisions
- Used `t3.micro` instead of `t2.micro`, since `t2.micro` is not free tier eligible
- Used Amazon Linux 2023 instead of Amazon Linux 2, since Amazon Linux 2 is no longer offered in AWS console. 
