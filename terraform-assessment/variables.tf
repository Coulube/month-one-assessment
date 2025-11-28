#############################################
# INPUT VARIABLES
#############################################

# AWS region (e.g. eu-north-1, us-east-1)
variable "region" {
  description = "AWS region to deploy resources"
  type        = string
}

# Your public IP address (no /32 here)
# e.g. 102.88.12.34
variable "my_ip" {
  description = "Your public IP address to allow SSH access to the bastion host"
  type        = string
}

# EC2 key pair name (must already exist in AWS)
variable "key_pair_name" {
  description = "Name of an existing EC2 key pair to use for SSH access"
  type        = string
}

# Instance types
variable "bastion_instance_type" {
  description = "Instance type for bastion host"
  type        = string
  default     = "t3.micro"
}

variable "web_instance_type" {
  description = "Instance type for web servers"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_type" {
  description = "Instance type for database server"
  type        = string
  default     = "t3.small"
}
