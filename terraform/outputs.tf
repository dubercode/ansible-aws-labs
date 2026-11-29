
output "vpc_id" {
  description = "Created VPC ID"
  value       = aws_vpc.lab.id
}

output "vpc_cidr" {
  description = "VPC CIDR block"
  value       = aws_vpc.lab.cidr_block
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = aws_subnet.public.id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.lab.id
}

output "security_group_id" {
  description = "EC2 Security Group ID"
  value       = aws_security_group.ansible_lab.id
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.ansible_node.id
}

output "public_ip" {
  description = "EC2 public IPv4 address"
  value       = aws_instance.ansible_node.public_ip
}

output "private_ip" {
  description = "EC2 private IPv4 address"
  value       = aws_instance.ansible_node.private_ip
}

output "public_dns" {
  description = "EC2 public DNS name"
  value       = aws_instance.ansible_node.public_dns
}

output "ami_id" {
  description = "Selected Ubuntu AMI ID"
  value       = data.aws_ami.ubuntu.id
}

output "ssh_connection" {
  description = "SSH connection command"
  value       = "ssh ubuntu@${aws_instance.ansible_node.public_ip}"
}
