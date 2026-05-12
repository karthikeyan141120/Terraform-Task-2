resource "aws_vpc" "mumbai_vpc" {
  provider = aws.mumbai

  cidr_block           = var.mumbai_vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-mumbai-vpc"
  }
}

resource "aws_subnet" "mumbai_public_subnet" {
  provider = aws.mumbai

  vpc_id                  = aws_vpc.mumbai_vpc.id
  cidr_block              = var.mumbai_public_subnet
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-mumbai-public-subnet"
  }
}

resource "aws_internet_gateway" "mumbai_igw" {
  provider = aws.mumbai

  vpc_id = aws_vpc.mumbai_vpc.id

  tags = {
    Name = "${var.project_name}-mumbai-igw"
  }
}

resource "aws_route_table" "mumbai_public_rt" {
  provider = aws.mumbai

  vpc_id = aws_vpc.mumbai_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.mumbai_igw.id
  }

  tags = {
    Name = "${var.project_name}-mumbai-public-rt"
  }
}

resource "aws_route_table_association" "mumbai_assoc" {
  provider = aws.mumbai

  subnet_id      = aws_subnet.mumbai_public_subnet.id
  route_table_id = aws_route_table.mumbai_public_rt.id
}
# SECURITY GROUP
resource "aws_security_group" "mumbai_sg" {
  provider = aws.mumbai

  name        = "mumbai-ec2-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.mumbai_vpc.id

  ingress {
    description = "SSH Access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP Access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow All Outbound Traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "mumbai-sg"
  }
}
# EC2 Instances
resource "aws_instance" "mumbai_ec2" {
  provider = aws.mumbai

  ami                    = var.mumbai_ami
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.mumbai_public_subnet.id
  vpc_security_group_ids = [aws_security_group.mumbai_sg.id]
  key_name = var.key_name_mumbai

  tags = {
    Name = "${var.project_name}-mumbai-ec2"
  }
}

#Another Region
resource "aws_vpc" "virginia_vpc" {
  provider = aws.virginia

  cidr_block           = var.virginia_vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project_name}-virginia-vpc"
  }
}

resource "aws_subnet" "virginia_public_subnet" {
  provider = aws.virginia

  vpc_id                  = aws_vpc.virginia_vpc.id
  cidr_block              = var.virginia_public_subnet
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-virginia-public-subnet"
  }
}

resource "aws_internet_gateway" "virginia_igw" {
  provider = aws.virginia

  vpc_id = aws_vpc.virginia_vpc.id

  tags = {
    Name = "${var.project_name}-virginia-igw"
  }
}

resource "aws_route_table" "virginia_public_rt" {
  provider = aws.virginia

  vpc_id = aws_vpc.virginia_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.virginia_igw.id
  }

  tags = {
    Name = "${var.project_name}-virginia-public-rt"
  }
}

resource "aws_route_table_association" "virginia_assoc" {
  provider = aws.virginia

  subnet_id      = aws_subnet.virginia_public_subnet.id
  route_table_id = aws_route_table.virginia_public_rt.id
}
# SECURITY GROUP
resource "aws_security_group" "virginia_sg" {
  provider = aws.virginia

  name        = "virginia-ec2-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.virginia_vpc.id

  ingress {
    description = "SSH Access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP Access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow All Outbound Traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "virginia-sg"
  }
}
# EC2 Instances
resource "aws_instance" "virginia_ec2" {
  provider = aws.virginia

  ami                    = var.virginia_ami
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.virginia_public_subnet.id
  vpc_security_group_ids = [aws_security_group.virginia_sg.id]
  key_name = var.key_name_virginia

  tags = {
    Name = "${var.project_name}-virginia-ec2"
  }
}