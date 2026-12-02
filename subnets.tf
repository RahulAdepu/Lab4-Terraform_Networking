resource "aws_subnet" "public-subnet" {
  #   count = 3
  count             = length(var.public_cidr_block)
  vpc_id            = aws_vpc.default.id
  cidr_block        = element(var.public_cidr_block, count.index + 1)
  availability_zone = element(var.azs, count.index)

  tags = {
    Name        = "${var.vpc_name}-Public-Subnet-${count.index + 1}"
    CostCenter  = local.CostCenter
    Owner       = local.Owner
    TeamDL      = local.TeamDL
    Environment = "${var.environment}"
  }
}

resource "aws_subnet" "private-subnet" {
  #   count = 3
  count             = length(var.private_cidr_block)
  vpc_id            = aws_vpc.default.id
  cidr_block        = element(var.private_cidr_block, count.index + 1)
  availability_zone = element(var.azs, count.index)

  tags = {
    Name        = "${var.vpc_name}-Private-Subnet-${count.index + 1}"
    CostCenter  = local.CostCenter
    Owner       = local.Owner
    TeamDL      = local.TeamDL
    Environment = "${var.environment}"
  }
}
