terraform {
  required_version = ">= 1.7.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }

  # backend에서 외부 버킷이나 서비스를 사용하는 경우 인프라 생성을 위한 iac 작업인데 state 기록을 위해 수동으로 먼저 서비스를 생성하고 iac 작업을 해야하는 치킨 vs 계란 이슈가 발생.
  backend "s3" {
  

  }

}

provider "aws" {
  region = "ap-southeast-2"

}

