# KEY_PAIR

resource aws_key_pair tfv_key_pair {
	key_name = var.key_pair
	public_key = var.public_key
}

# VPC DFAULT
resource aws_default_vpc tfv_default_vpc {
	# as being a default vpc, we don't have to specify anything
}

# CUSTOM VPC, If we want to create our custom vpc, then we also have to define the subnets....

resource aws_vpc tfv_vpc {
	cidr_block = var.vpc_cidr
	enable_dns_hostnames = true
	enable_dns_support = true
	
	tags = {
		Name = var.vpc_name
	}
}

# PUBLIC SUBNET
resource aws_subnet tfv_public_subnet {
	vpc_id = aws_vpc.tfv_vpc.id
	cidr_block = "10.0.1.0/24"
	availability_zone = "ap-south-1a"
	
	tags = {
		Name = "public-subnet"
	}
}

#PRIVATE SUBNET
resource aws_subnet tfv_private_subnet {
	vpc_id = aws_vpc.tfv_vpc.id
	cidr_block = "10.0.2.0/24"
	availability_zone = "ap-south-1b"
	
	tags = {
		Name = "private-subnet"
	}
}

# Internet gateway

resource aws_internet_gateway tfv_ig {
	vpc_id = aws_vpc.tfv_vpc.id
	
	tags = {
		Name = "internet-gateway"
	}
}


# ROUTE TABLE

resource aws_route_table tfv_route_table {
	vpc_id = aws_vpc.tfv_vpc.id
	
	route {
		cidr_block = "0.0.0.0/0"
		gateway_id = aws_internet_gateway.tfv_ig.id
	}
	
	tags = {
		Name = "route-table"
	}
}

# ASSOCIATE ROUTE TABLE WITH SUBNET

resource aws_route_table_association tfv_rta {
	subnet_id = aws_subnet.tfv_public_subnet.id
	route_table_id = aws_route_table.tfv_route_table.id
}


# SG

resource aws_security_group tfv_sec_grp {
	name = var.sg_name
	vpc_id = aws_vpc.tfv_vpc.id
	
	ingress {
		from_port = 22
		to_port = 22
		cidr_blocks = ["0.0.0.0/0"]
		protocol = "tcp"
		description = "SSH port 22 open"
	}
	
	ingress {
		from_port = 80
		to_port = 80
		cidr_blocks = ["0.0.0.0/0"]
		protocol = "tcp"
		description = "HTTP port 80 open"
	}
	
	egress {
		from_port = 0
		to_port = 0
		cidr_blocks = ["0.0.0.0/0"]
		protocol = -1
	}
}

# EC2

resource aws_instance tfv_ec2_instance {
	for_each = tomap({
		instance-1-byme = "t2.micro"
		instance-2-byme = "t3.micro"
		instance-3-byme = "t2.nano"
	})
	key_name = aws_key_pair.tfv_key_pair.key_name
	ami = "adjhfefnheohohfe"
	instance_type = each.value
	security_groups = ["aws_security_group.tfv_sec_grp.name"]
	
	tags = {
		Name = each.key
		
	}
}
	
