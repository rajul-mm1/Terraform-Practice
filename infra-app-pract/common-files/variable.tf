variable "env" {
    description = "this is the environment for my app"
    type = string
}

variable "bkt_name" {
    description = "this is my bucket name"
    type = string
}

variable "instance_count" {
    description = "this is the number of instances"
    type = number
}

variable "instance_type" {
    description = "this is the instance type"
    type = string
}

variable "ami_id" {
     description = "this is the ami id for my instance"
    type = string
}

variable "hash_key" {
     description = "this is the dynamodb table for my instance"
    type = string
}