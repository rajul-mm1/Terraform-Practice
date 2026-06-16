terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket = "tf-statefile-bkt-tia"
    key = "terraform.tfstate"
    region = "us-east-1"
    dynamodb_table = "tf_statefile_table"
  }
}