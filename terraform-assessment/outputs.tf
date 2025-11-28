#############################################
# OUTPUTS
#############################################

# VPC ID
output "vpc_id" {
  description = "ID of the TechCorp VPC"
  value       = aws_vpc.techcorp_vpc.id
}

# Application Load Balancer DNS name
output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = aws_lb.alb.dns_name
}

# Bastion public IP
output "bastion_public_ip" {
  description = "Public IP of the bastion host"
  value       = aws_eip.bastion_eip.public_ip
}
