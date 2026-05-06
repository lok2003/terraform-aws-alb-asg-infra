# 🚀 Terraform AWS Infrastructure: ALB + ASG + Launch Template

## 📌 Overview

This project provisions a highly available and scalable web infrastructure on AWS using **Terraform**.

It deploys:

* VPC with public & private subnets
* Internet Gateway
* Security Groups
* EC2 (for AMI creation)
* Custom AMI
* Launch Template
* Auto Scaling Group (ASG)
* Application Load Balancer (ALB)
* Nginx web server with a deployed HTML template

---

## 🏗️ Architecture

```
User (Internet)
      ↓
Application Load Balancer (ALB)
      ↓
Target Group
      ↓
Auto Scaling Group (ASG)
      ↓
EC2 Instances (via Launch Template)
```

---

## ⚙️ Technologies Used

* Terraform (>= 1.5)
* AWS Provider (~> 6.0)
* Ubuntu 24.04 AMI
* Nginx Web Server

---

## 📂 Project Structure

```
.
├── provider.tf
├── vpc.tf
├── sg.tf
├── ec2.tf
├── load_balancer.tf
├── variables.tf
├── terraform.tfvars
├── output.tf
└── README.md
```

---

## 🔧 Features

* Custom VPC with CIDR block
* Multiple public & private subnets
* Internet Gateway for public access
* Secure Security Groups (ALB → EC2 only)
* EC2 instance with Nginx installation
* Website deployment using TemplateMo template
* AMI creation from EC2
* Launch Template for reusable configuration
* Auto Scaling Group for scalability
* Application Load Balancer for traffic distribution

---

## 🚀 Setup Instructions

### 1️⃣ Initialize Terraform

```bash
terraform init
```

---

### 2️⃣ Validate Configuration

```bash
terraform validate
```

---

### 3️⃣ Plan Deployment

```bash
terraform plan
```

---

### 4️⃣ Apply Infrastructure

```bash
terraform apply
```

---

## 🌐 Access Application

After deployment, Terraform outputs:

```bash
alb_dns = <ALB-DNS>
```

Open in browser:

```
http://<ALB-DNS>
```

---

## 🔑 SSH Access (Only if EC2 is used)

```bash
ssh ubuntu@<public-ip>
```

> Note: When using Auto Scaling Group, instances are dynamic and not meant for direct SSH.

---

## 📦 Deployment Details

### Nginx Setup via `user_data`

* Installs Nginx
* Downloads website template
* Deploys files to `/var/www/html`

---

## ⚠️ Important Notes

* EC2 instances in ASG do not have fixed public IPs
* Always use ALB DNS to access application
* Security group allows:

  * Port 80 from ALB only
  * Port 22 for SSH (optional)
* `~/.ssh` paths are not supported in Terraform → use full path

---

## 🧪 Verification

### Check ALB

```bash
terraform output alb_dns
```

---

### Check ASG

```bash
aws autoscaling describe-auto-scaling-groups
```

---

### Check Nginx (inside EC2)

```bash
systemctl status nginx
```

---

## 🧹 Destroy Infrastructure

```bash
terraform destroy
```

---

## 🔥 Future Improvements

* Move EC2 instances to private subnet
* Add NAT Gateway
* Enable HTTPS (SSL with ACM)
* Add Auto Scaling policies (CPU-based scaling)
* Add CloudWatch monitoring

---

## 👨‍💻 Author

* Terraform AWS Project
* Built for DevOps learning & practice

---
