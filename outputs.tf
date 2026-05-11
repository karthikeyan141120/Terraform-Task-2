output "mumbai_ec2_public_ip" {
  value = aws_instance.mumbai_ec2.public_ip
}

output "virginia_ec2_public_ip" {
  value = aws_instance.virginia_ec2.public_ip
}

output "mumbai_vpc_id" {
  value = aws_vpc.mumbai_vpc.id
}

output "virginia_vpc_id" {
  value = aws_vpc.virginia_vpc.id
}