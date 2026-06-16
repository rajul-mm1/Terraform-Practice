module "dev-infra" {
    source = "./common-files"
    env = "dev"
    bkt_name = "tia-app-bkt-s3"
    instance_count = 1
    instance_type = "t2.micro"
    ami_id = "ami-0b6d9d3d33ba97d99" # ubuntu
    hash_key = "employee_id"   
}

module "prod-infra" {
    source = "./common-files"
    env = "prod"
    bkt_name = "tia-app-bkt-s3"
    instance_count = 2
    instance_type = "t2.medium"
    ami_id = "ami-0b6d9d3d33ba97d99" # ubuntu
    hash_key = "employee_id"   
}

module "stg-infra" {
    source = "./common-files"
    env = "stg"
    bkt_name = "tia-app-bkt-s3"
    instance_count = 1
    instance_type = "t2.small"
    ami_id = "ami-0b6d9d3d33ba97d99" # ubuntu
    hash_key = "employee_id"   
}