terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

# Multi Region 사용시
# provider "aws" {
#   alias  = "us_east"
#   region = "us-east-1"
# }