#creating variables for instance module
variable "instance_type_app" {
  description = "EC2 instance type for application server"
  type        = string
  default     = "t2.micro"
}
variable "ubuntu_ami" {
  default = "ami-0f5fcdfbd140e4ab7"
}
variable "linux_ami" {
  default = "ami-06f1fc9ae5ae7f31e"
}


variable "aws_availability_zone_1" {}
variable "aws_availability_zone_2" {}

variable "public_subnet" {}
variable "public_subnet2" {}
variable "private_subnet" {}
variable "private_subnet2" {}
variable "tier2_public_sg" {}
