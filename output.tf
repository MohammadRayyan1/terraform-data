

output ec2_instance_public_ip {
	value = { for key, value in aws_instance.tfv_ec2_instance : key => value.public_ip }
}

output ec2_instance_public_dns {
	value = { for key, value in aws_instance.tfv_ec2_instance : key => value.public_dns }
}

output ec2_instance_private_ip {
       	value = { for key, value  in aws_instance.tfv_ec2_instance : key => value.private_ip }
}

output ec2_instance_private_dns {
        value = { for key, value in aws_instance.tfv_ec2_instance : key => value.private_dns }
}
