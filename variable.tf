# KEY_PAIR

variable key_pair {
	default = "my-tfv-key-pair"
}

variable public_key {
	default = "paste your public key"
}


# VPC

variable vpc_cidr {
	default = "10.0.0.0/16"
}

variable vpc_name {
	default =  "my-first-custom-vpc"
}


# SECURITY GROUP

variable sg_name {
	default = "my_security_group"
}



# EC2 INSTANCE
variable instance_type {
	default = "t2.micro"
}

variable ec2_name {
	default = "My_instance"
}
