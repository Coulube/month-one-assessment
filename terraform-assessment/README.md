AltSchool Cloud Engineering – Terraform VPC Project

Automated Multi-Tier AWS Infrastructure Deployment Using Terraform

This project automates the deployment of a complete 3-tier AWS infrastructure using Terraform, following the architecture required in the AltSchool Cloud Engineering assessment.

---

📌Project Overview

This project deploys:

1️⃣ Networking Layer

1 VPC (CIDR: `10.0.0.0/16`)
2 Public Subnets (10.0.1.0/24, 10.0.2.0/24)
2 Private Subnets (10.0.3.0/24, 10.0.4.0/24)
Internet Gateway
2 NAT Gateways (one per public subnet)
Public & Private Route Tables

2️⃣ Compute Layer

Bastion Host (Public Subnet – SSH Entry Point)
Two Web Servers (Private Subnets – Apache installed)
One Database Server (Private Subnet – PostgreSQL installed)

3️⃣ Load Balancing Layer

Application Load Balancer (ALB)
  → Routes HTTP traffic to both web servers
  → Uses a target group with health checks

4️⃣ Security Layer

Bastion SG: Allows SSH ONLY from my personal public IP
Web SG: Allows HTTP/HTTPS from anywhere
DB SG: Allows PostgreSQL only from web servers

5️⃣ Automation Layer

User-data scripts automatically install:

Apache on web servers
PostgreSQL on DB server
Custom index pages with the Instance ID

---

📁Project Structure

```
terraform-assessment/
│── main.tf
│── variables.tf
│── outputs.tf
│── terraform.tfvars
│── user_data/
│     ├── web_server_setup.sh
│     └── db_server_setup.sh
│── evidence/
│     ├── terraform-apply.png
│     ├── aws-vpc.png
│     ├── aws-subnets.png
│     ├── aws-route-tables.png
│     ├── alb-dashboard.png
│     ├── alb-target-group.png
│     ├── web1-output.png
│     ├── web2-output.png
│     ├── db-connection.png
│     └── bastion-ssh.png
│── README.md
```

---

🎯How to Deploy This Project

1️. Initialize Terraform

```
terraform init
```

2. Validate configuration

```
terraform validate
```

3. Preview the infrastructure

```
terraform plan
```

4. Deploy to AWS

```
terraform apply
```

---

📤Outputs After Deployment

After running `terraform apply`, Terraform produced these results:

```
alb_dns_name      = "techcorp-alb-656128059.eu-north-1.elb.amazonaws.com"
bastion_public_ip = "13.62.153.17"
vpc_id            = "vpc-001d6748982a0c5ac"
```

---

🖥️ Testing the Infrastructure

1️⃣ Verify Bastion Host (SSH)

Use the EIP assigned to the bastion:

```
ssh -i "altschool-key.pem" ec2-user@13.62.153.17
```

---

2️⃣ Verify Web Servers (Private Subnet Access Through Bastion)

Web Server 1

```
ssh ec2-user@10.0.3.237
cat /var/www/html/index.html
```

Expected output:

```
<h1>Welcome to Web Server i-0eafd69df97773044</h1>
```

### Web Server 2

```
ssh ec2-user@10.0.4.188
cat /var/www/html/index.html
```

Expected:

```
<h1>Welcome to Web Server i-0734d6a6e02004c66</h1>
```

---

3️⃣ Verify DB Server (PostgreSQL)**

From web server:

```
ssh ec2-user@10.0.3.177
sudo -i -u postgres
psql
```

Expected:

```
postgres=#
```

---

4️⃣ Test the ALB in Browser**

Open:

```
http://techcorp-alb-656128059.eu-north-1.elb.amazonaws.com
```

Then refresh repeatedly.

You should see alternating outputs:

```
Welcome to Web Server i-0eafd69df97773044
Welcome to Web Server i-0734d6a6e02004c66
```

This confirms **load balancing is working**.

---

 📸Evidence

All required screenshots are stored in the folder:

```
terraform-assessment/evidence/
```

Included screenshots:

* Terraform apply output
* VPC page
* Subnets page
* Route tables
* NAT gateways
* ALB dashboard
* Target groups
* Web server responses
* Bastion SSH
* DB server psql login

---

🧹 Clean Up (Optional)

To avoid paying AWS charges:

```
terraform destroy
```

---

 ✅ Conclusion

This project successfully automates the provisioning of a complete 3-tier architecture using Terraform.
It includes networking, security, compute, load balancing, databases, and automation via user-data scripts.

It meets all AltSchool assessment requirements.





