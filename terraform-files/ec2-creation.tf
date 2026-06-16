# key pair linking

resource "aws_key_pair" "my_key_pair" {
  key_name   = "tf-key-pair"
  public_key = file("tf-key-pair.pub")     # create your own key and use it over here as I have put it in .gitignore
}

#default vpc creation

resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}

# security group creation
resource "aws_security_group" "allow_ssh" {
  name        = "my_security_group"
  description = "Allow SSH inbound traffic"
  vpc_id      = aws_default_vpc.default.id   # interpolation 

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH from anywhere"
  }

  ingress {
    from_port = 80
    to_port   = 80
    protocol  = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP from anywhere"
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"  # it means that can be any protocol and access any port
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }
}

# ec2 instance creation
resource "aws_instance" "my_ec2_instance" {
  count = 2  # meta arg to create multiple copies
  ami           = var.ec2_ami_id  # Amazon Linux 2 AMI (HVM), SSD Volume Type
  instance_type = var.ec2_instance_type
  key_name      = aws_key_pair.my_key_pair.key_name
  security_groups = [aws_security_group.allow_ssh.name]  # interpolation 
  user_data = file("install_nginx.sh")  # to install nginx on the instance

  tags = {
    Name = "VS-CODE-EC2-TF"
  }

  root_block_device {
    volume_size = var.env == "prod" ? 20 : var.ec2_storage_size  # conditional stats
    volume_type = "gp3"
  }
}
