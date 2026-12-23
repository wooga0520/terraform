terraform {
  required_version = "~> 1.0"
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 5.0"
    }
    
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

provider "aws" {
  region = "ap-southeast-2"
  alias  = "second"

  default_tags {
    tags = {
      Provider = "second"
    }
  }
}

resource "aws_s3_bucket" "default" {
  bucket = "some-random-bucket-name-asdasdasdsa"
}

resource "aws_s3_bucket" "second" {
  bucket   = "some-random-bucket-name-1231313123"
  provider = aws.second
}