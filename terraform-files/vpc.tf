module "vpc" {
  source = "terraform-aws-modules/vpc/aws"  # module source defines from which location to download the module code

  name = "tf-vpc-test"  
  cidr = "10.0.0.0/16"    # cidr blocks can be more easily understood by cidr.xyz site

  azs             = ["us-east-1a", "us-east-1b"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets  = ["10.0.101.0/24", "10.0.102.0/24"]

  enable_nat_gateway = true
  enable_vpn_gateway = true

  tags = {
    Terraform = "true"
    Environment = var.env
  }
}