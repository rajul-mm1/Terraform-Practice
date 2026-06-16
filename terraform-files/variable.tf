variable "ec2_instance_type" {
    default = "t2.micro"
    type = string
}

variable "ec2_ami_id" {
    default = "ami-091138d0f0d41ff90"
    type = string
}

variable "ec2_storage_size" {
    default = 8
    type = number
}

variable "env" {
    default = "prod"
    type = string
}