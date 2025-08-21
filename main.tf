# in the previous folder terrafrom_code, we have perfomed the following steps:
# 1. Created a VPC
# 2. Created a Public and private Subnet  
# 3. Created a Security Group, NAT Gateway, and Internet Gateway
# 4. Created a Route Table and associated it with the Public Subnet
# 5. Created a Route Table and associated it with the Private Subnet

# In this we will create instances in both the public and private subnets.


# Create aws vpc

resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block_vpc
  instance_tenancy = var.instance_tenancy

  tags = {
    Name = var.vpc_name
  }
}

# create aws public subnet

resource "aws_subnet" "public" {

  vpc_id     = aws_vpc.main.id
  cidr_block = var.cidr_block_public
  availability_zone = var.availability_zone_public   # replace with ur availability zone

  tags = {
    Name = var.subnet_name_public
  }
}

# create aws private subnet

resource "aws_subnet" "private" {

  vpc_id     = aws_vpc.main.id
  cidr_block = var.cidr_block_private
  availability_zone = var.availability_zone_private    # replace with ur availability zone

  tags = {
    Name = var.subnet_name_private     
  }
}

# create internet gateway

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = var.internet_gateway_name
  }
}

# create a public route table

resource "aws_route_table" "public" {

  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.cidr_block_public_route
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = var.name_public_route
  }
}

# associate route table

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# Create elastic ip address

resource "aws_eip" "lb" {
  domain   = var.elastic_ip_domain

  tags = {
    Name= var.elastic_ip_name
  }
}

# Create NAT gateway

resource "aws_nat_gateway" "example" {

  subnet_id     = aws_subnet.public.id
  allocation_id = aws_eip.lb.id     #aws_eip.lb.allocation_id

  tags = {
    Name = var.nat_gateway_name
  }
}

# create a private route table

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.cidr_block_private_route
    nat_gateway_id = aws_nat_gateway.example.id
  }

  tags = {
    Name = var.name_private_route
  }
}

# associate route table

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}


# create instacne in public subnet

resource "aws_instance" "public_instance" {
  ami           = var.ami_id_public              ## Replace with ur region ami id -> go to aws console and search for ami in ec2 dashboard, copy any ami id
  instance_type = var.instance_type_public
  key_name = var.key_name_public          # replace with your key pair name, make sure you have created a key pair in the same region where you are creating the instance
  subnet_id = aws_subnet.public.id
  associate_public_ip_address = true
  

  tags = {
    Name = var.public_ec2_name
  }
}

resource "aws_instance" "private_instance" {

  ami           = var.ami_id_private          # Replace with ur region ami id -> go to aws console and search for ami in ec2 dashboard, copy any ami id

  instance_type = var.instance_type_private
  key_name = var.key_name_private             # Replace with your key pair name, make sure you have created a key pair in the same region where you are creating the instance
  subnet_id = aws_subnet.private.id  # here we cannot access to the private ec2 instance that we have created, we have another way for that
  associate_public_ip_address = false
  

  tags = {
    Name = var.private_ec2_name
  }
}



