
# VPC Migration
moved {
  from = aws_vpc.main
  to   = module.networking.aws_vpc.main
}

# Public Subnet 1
moved {
  from = aws_subnet.public_1
  to   = module.networking.aws_subnet.public_1
}

# Public Subnet 2
moved {
  from = aws_subnet.public_2
  to   = module.networking.aws_subnet.public_2
}

# Private Subnet 1
moved {
  from = aws_subnet.private_1
  to   = module.networking.aws_subnet.private_1
}

# Private Subnet 2
moved {
  from = aws_subnet.private_2
  to   = module.networking.aws_subnet.private_2
}

# Internet Gateway
moved {
  from = aws_internet_gateway.main
  to   = module.networking.aws_internet_gateway.main
}

# Public Route Table
moved {
  from = aws_route_table.public
  to   = module.networking.aws_route_table.public
}

# Private Route Table
moved {
  from = aws_route_table.private
  to   = module.networking.aws_route_table.private
}

# Public Subnet 1 Association
moved {
  from = aws_route_table_association.public_1
  to   = module.networking.aws_route_table_association.public_1
}

# Public Subnet 2 Association
moved {
  from = aws_route_table_association.public_2
  to   = module.networking.aws_route_table_association.public_2
}

# Private Subnet 1 Association
moved {
  from = aws_route_table_association.private_1
  to   = module.networking.aws_route_table_association.private_1
}

# Private Subnet 2 Association
moved {
  from = aws_route_table_association.private_2
  to   = module.networking.aws_route_table_association.private_2
}

# Security Group
moved {
  from = aws_security_group.web
  to   = module.security.aws_security_group.web
}

# Inbound HTTP Rule
moved {
  from = aws_vpc_security_group_ingress_rule.http
  to   = module.security.aws_vpc_security_group_ingress_rule.http
}

# Outbound Rule
moved {
  from = aws_vpc_security_group_egress_rule.outbound
  to   = module.security.aws_vpc_security_group_egress_rule.outbound
}
