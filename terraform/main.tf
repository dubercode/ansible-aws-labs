
###########################################################
# DATA SOURCES
###########################################################

# Retrieve the latest official Ubuntu 24.04 LTS AMI.
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

###########################################################
# SECURITY - EC2 KEY PAIR
###########################################################

resource "aws_key_pair" "ansible_lab" {
  key_name   = "${var.project_name}-key"
  public_key = file(pathexpand(var.public_key_path))

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-key"
  })
}

###########################################################
# NETWORKING - VPC
###########################################################

resource "aws_vpc" "lab" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-vpc"
  })
}

###########################################################
# NETWORKING - PUBLIC SUBNET
###########################################################

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.lab.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-public-subnet"
    Tier = "public"
  })
}

###########################################################
# NETWORKING - INTERNET GATEWAY
###########################################################

resource "aws_internet_gateway" "lab" {
  vpc_id = aws_vpc.lab.id

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-igw"
  })
}

###########################################################
# NETWORKING - ROUTE TABLE
###########################################################

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.lab.id

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-public-rt"
  })
}

# Default route to the Internet Gateway.
resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.lab.id
}

# Associate the public subnet with the public route table.
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

###########################################################
# SECURITY GROUP
###########################################################

resource "aws_security_group" "ansible_lab" {
  name_prefix = "${var.project_name}-"
  description = "Security group for Ansible managed EC2 node"
  vpc_id      = aws_vpc.lab.id

  # Allow SSH only from the administrator's public IP.
  ingress {
    description = "SSH from authorized administrator IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  # Outbound connectivity for package installation and updates.
  egress {
    description = "Outbound IPv4 connectivity"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-sg"
  })
}

###########################################################
# COMPUTE - EC2 INSTANCE
###########################################################

resource "aws_instance" "ansible_node" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name      = aws_key_pair.ansible_lab.key_name


  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.ansible_lab.id]
  associate_public_ip_address = true

  # Enforce IMDSv2.
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  # Encrypted root volume.
  root_block_device {
    volume_type           = "gp3"
    volume_size           = 8
    encrypted             = true
    delete_on_termination = true
  }

  # Ensure the network route is ready before provisioning EC2.
  depends_on = [
    aws_route_table_association.public,
    aws_route.public_internet
  ]

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-web01"
    Role = "webserver"
  })
}
