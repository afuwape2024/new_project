#create html web instance to serve web page
resource "aws_instance" "tier2_ubuntu_publicaz1_instance" {
  ami                    = var.ubuntu_ami
  instance_type          = var.instance_type_app
  subnet_id              = var.public_subnet
  availability_zone = var.aws_availability_zone_1
  vpc_security_group_ids = [var.tier2_public_sg]
  associate_public_ip_address = true    
    user_data = <<-EOF
                #!/bin/bash
                apt update -y
                apt install -y apache2
                systemctl start apache2
                systemctl enable apache2
                echo "<html><body><h1>Welcome to Tier 2 ubuntu public subnet1 Application Server in az1 </h1></body></html>" > /var/www/html/index.html
                EOF 
    tags = {    
      Name = "tier2_public_instance in az1"
    }
}   
#=========================================================================
# #create the private instance
# resource "aws_instance" "tier2_privateaz1_instance" {
#   ami                    = var.ubuntu_ami
#   instance_type          = var.instance_type_app
#   subnet_id              = var.private_subnet
#   availability_zone = var.aws_availability_zone_1
#   vpc_security_group_ids = [var.tier2_public_sg]
#   associate_public_ip_address = false    
#     tags = {    
#       Name = "tier2_private_instance in az1"
#     }
# }   

#=========================================================================
#==================================================================
#create html web with "welcome" file to serve web page
resource "aws_instance" "tier2_linux_publicaz2_instance" {
  ami                    = var.linux_ami
  instance_type          = var.instance_type_app
  subnet_id              = var.public_subnet2
  availability_zone = var.aws_availability_zone_2
  vpc_security_group_ids = [var.tier2_public_sg]
  associate_public_ip_address = true    
    user_data = <<-EOF
                #!/bin/bash
                yum update -y
                yum install -y httpd
                systemctl start httpd
                systemctl enable httpd
                TOKEN=`curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600"`
                AZ=`curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/placement/availability-zone`
                echo "<html><body><h1>Welcome to Tier 2 linux public subnet2 Application Server in $AZ </h1></body></html>" > /var/www/html/index.html
                EOF 
    tags = {    
      Name = "tier2_public_instance in az2"
    }
}

#create the private instance
# resource "aws_instance" "tier2_privateaz2_instance" {
#   ami                    = var.linux_ami
#   instance_type          = var.instance_type_app
#   subnet_id              = var.private_subnet2
#   availability_zone = var.aws_availability_zone_2
#   vpc_security_group_ids = [var.tier2_public_sg]
#   associate_public_ip_address = false    
#     tags = {    
#       Name = "tier2_private_instance in az2"
#     }
# }  