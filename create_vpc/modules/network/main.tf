resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  tags = {
    name = "${var.network_name}-vpc"
  }
}

# Declare the data source
data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs = { for i, az in data.aws_availability_zones.available.names : az => i }
}

resource "aws_subnet" "public" {
  for_each          = local.azs
  vpc_id            = aws_vpc.main.id
  availability_zone = each.key
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, each.value)
}

resource "aws_internet_gateway" "learner_gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = var.network_name
  }
}


resource "aws_route_table" "learner_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.learner_gw.id
  }

  tags = {
    Name = "${var.network_name}-learner-route-table"
  }
}

resource "aws_route_table_association" "learner_rta" {
  for_each       = aws_subnet.public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.learner_rt.id
}
