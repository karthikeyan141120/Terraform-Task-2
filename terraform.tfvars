project_name = "multi-region-demo"

mumbai_region   = "ap-south-1"
virginia_region = "us-east-1"

instance_type = "t2.micro"
# Amazon Linux 2 AMI
mumbai_ami   = "ami-01b40e1bcccae197a"
virginia_ami = "ami-0a59ec92177ec3fad"

# Mumbai NW
mumbai_vpc_cidr     = "10.0.0.0/16"
mumbai_public_subnet = "10.0.1.0/24"

# Virginia NW
virginia_vpc_cidr     = "20.0.0.0/16"
virginia_public_subnet = "20.0.1.0/24"
key_name_mumbai = "karthifile"
key_name_virginia = "testKarthi"