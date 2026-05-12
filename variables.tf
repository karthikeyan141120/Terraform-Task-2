variable "mumbai_region" {
  type = string
}
variable "virginia_region" {
  type = string
}
variable "instance_type" {
  type = string
}
variable "mumbai_ami" {
  type = string
}
variable "virginia_ami" {
  type = string
}
variable "project_name" {
  type = string
}
variable "mumbai_vpc_cidr" {
  type = string
}
variable "mumbai_public_subnet" {
  type = string
}
variable "virginia_vpc_cidr" {
  type = string
}
variable "virginia_public_subnet" {
  type = string
}
variable "key_name_mumbai" {
  description = "AWS EC2 Key Pair Name"
  type        = string
}
variable "key_name_virginia" {
  description = "AWS EC2 Key Pair Name"
  type        = string
}