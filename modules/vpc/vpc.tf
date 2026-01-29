resource "aws_vpc" "vpc_mern" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "vpc_mern"
  }
}

resource "aws_subnet" "public_mern" {
  vpc_id = aws_vpc.vpc_mern.id
  cidr_block = var.cidr_block_public
  availability_zone = "ap-south-1a"
  tags = {
    Name = "public_subnet_mern"
  }
}
resource "aws_subnet" "private_mern" {
  vpc_id = aws_vpc.vpc_mern.id
  cidr_block = var.cidr_block_private
  availability_zone = "ap-south-1b"
  tags = {
    Name = "private_subnet_mern"
  }
}

resource "aws_subnet" "database_mern" {
  vpc_id = aws_vpc.vpc_mern.id
  cidr_block = var.cidr_block_database
  availability_zone = "ap-south-1c"
  tags = {
    Name = "database_subnet_mern"
  }
}

resource "aws_internet_gateway" "igw_mern" {
    vpc_id = aws_vpc.vpc_mern.id
    tags = {
        Name = "igw_mern"
    }
}

resource "aws_route_table" "public_rt_mern" {
    vpc_id = aws_vpc.vpc_mern.id
    tags = {
        Name = "public_route_table_mern"
    }

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw_mern.id
    }
}

resource "aws_route_table" "private_rt_mern" {
    vpc_id = aws_vpc.vpc_mern.id
    tags = {
        Name = "private_route_table_mern"
    } 
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.nat_mern.id
    }
}

resource "aws_route_table" "database_rt_mern" {
    vpc_id = aws_vpc.vpc_mern.id
    tags = {
        Name = "database_route_table_mern"
    }
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.nat_mern.id
    }
}

resource "aws_route_table_association" "public_assoc_mern" {
    subnet_id = aws_subnet.public_mern.id
    route_table_id = aws_route_table.public_rt_mern.id
}
resource "aws_route_table_association" "private_assoc_mern" {
    subnet_id = aws_subnet.private_mern.id
    route_table_id = aws_route_table.private_rt_mern.id
}
resource "aws_route_table_association" "database_assoc_mern" {
    subnet_id = aws_subnet.database_mern.id
    route_table_id = aws_route_table.database_rt_mern.id
}

resource "aws_nat_gateway" "nat_mern" {
    allocation_id = aws_eip.eip_nat_mern.id
    subnet_id     = aws_subnet.public_mern.id
    tags = {
        Name = "nat_gateway_mern"
    }
}

resource "aws_eip" "eip_nat_mern" {
    domain = "vpc"
    tags = {
        Name = "eip_nat_mern"
    }
}

