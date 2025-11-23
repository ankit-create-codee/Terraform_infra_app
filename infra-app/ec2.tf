#key_pair
resource "aws_key_pair" "mykey"{
   
   key_name = "${var.env}-infra-app-keypair"
   public_key = file("${path.module}/anki.pub")

  
}

#VPC and security group
resource aws_default_vpc default{
    
}
resource "aws_security_group" "my_sg" {
  name        = "${var.env}-my-security-group"
  description = "Allow 22,80,443,8000"
  vpc_id      = aws_default_vpc.default.id
ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.env}-MySecurityGroup"
    Environment= var.env
  }
}
resource "aws_instance" "my_ec2" {
  count= var.instance_count
  depends_on = [ aws_security_group.my_sg, aws_key_pair.mykey ]
   ami           = var.ami_id
  instance_type = var.instance_type
  key_name = aws_key_pair.mykey.key_name
  security_groups = [aws_security_group.my_sg.name]

  root_block_device {
    volume_size = var.volume-size   # GB
    volume_type = "gp3"
    delete_on_termination = true
  }
 
  tags= {
    Name = "${var.env}-infra-app-instance"
    Environment= var.env
  }
} 