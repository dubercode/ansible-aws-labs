
variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "availability_zone" {
  description = "Availability Zone for the public subnet"
  type        = string
  default     = "us-east-1a"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "public_key_path" {
  description = "Path to the local SSH public key"
  type        = string
  default     = "~/.ssh/ansible-aws-lab.pub"
}

variable "allowed_ssh_cidr" {
  description = "Public IPv4 CIDR allowed to access SSH"
  type        = string

  validation {
    condition = can(cidrnetmask(var.allowed_ssh_cidr)) && (
      can(regex("/32$", var.allowed_ssh_cidr))
    )

    error_message = "Provide a valid IPv4 CIDR with a /32 prefix."
  }
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.20.1.0/24"
}

variable "project_name" {
  description = "Project identifier"
  type        = string
  default     = "ansible-aws-automation-labs"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "common_tags" {
  description = "Common resource tags"
  type        = map(string)

  default = {
    Project     = "ansible-aws-automation-labs"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}
