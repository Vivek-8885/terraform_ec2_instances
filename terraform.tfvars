# values of vpc variables

cidr_block_vpc="10.0.0.0/16"
instance_tenancy="default"
vpc_name="vivek-vpc"


# values of public subnet variables

cidr_block_public="10.0.1.0/24"
availability_zone_public="us-west-1c" 
subnet_name_public="vivek-public-subnet"


#values of private subnet variables

cidr_block_private="10.0.2.0/24"
availability_zone_private="us-west-1b"
subnet_name_private="vivek-private-subnet"


# values of internet gateway variables
internet_gateway_name="vivek-IGW"



#values of public route table variables
cidr_block_public_route="0.0.0.0/0"
name_public_route="vivek-pub-RT"


#values of elastic ip adress variables
elastic_ip_domain="vpc"
elastic_ip_name="vivek-EIP"



#values of nat gateway variables
nat_gateway_name="vivek-NAT-GW"


#values of private route table variables
cidr_block_private_route="0.0.0.0/0"
name_private_route="vivek-pvt-RT"


#values of instance in public subnet variables
ami_id_public="ami-0fa3a4915333e2850"  
instance_type_public="t3.small"
key_name_public="vivek-pair-2"  
public_ec2_name="vivek-server-1"


#values of instance in private subnet variables
ami_id_private="ami-0fa3a4915333e2850"
instance_type_private="t3.small"
key_name_private="vivek-pair-2"
private_ec2_name="vivek-server-2"

