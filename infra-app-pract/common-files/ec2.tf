# key pair linking

resource "aws_key_pair" "my_key_pair" {
  key_name   = "${var.env}-app-key"
  public_key = file("tf-key-pair.pub")       # create your own key and use it over here as I have put it in .gitignore
}

  tags = {
    Environment = var.env
  }
}

#default vpc creation

resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}

# security group creation
resource "aws_security_group" "my-app-security-grp" {
  name        = "${var.env}-app-security-grp"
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

  ingress {
    from_port = 8000
    to_port = 8000
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "allow traffic from flask app"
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
  count = var.instance_count # meta arg to create multiple copies

  depends_on = [aws_key_pair.my_key_pair, aws_security_group.my-app-security-grp]

  ami           = var.ami_id  # Amazon Linux 2 AMI (HVM), SSD Volume Type

  instance_type = var.instance_type

  key_name      = aws_key_pair.my_key_pair.key_name
  security_groups = [aws_security_group.my-app-security-grp.name]  # interpolation 
  user_data = file("install_nginx.sh")  # to install nginx on the instance

  root_block_device {
    volume_size = var.env == "prod" ? 20 : 10  # conditional stats
    volume_type = "gp3"
  }

  tags = {
    Name = "${var.env}-app-instance"
    Environment = var.env
  }
}
