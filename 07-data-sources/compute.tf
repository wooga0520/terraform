# Region 별로 provider 설정함
# data "aws_ami" "ubuntu_us" {
#   most_recent = true
#   owners      = ["099720109477"] # Canonical(Ubuntu 제작사) 계정
#   provider = aws.us_east
#   filter {
#     name   = "name"
#     values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
#   }

#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }
# }

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical(Ubuntu 제작사) 계정

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

data "aws_vpc" "prod_vpc" {
  # 매칭이 안될 시 에러 발생
  tags = {
    Env = "Prod"
  }
}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_iam_policy_document" "static-web" {
  statement {
    sid = "PublicReadGetObject"

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    actions = ["s3:GetObject"]

    resources = ["${aws_s3_bucket.public_read_bucket.arn}/*"]

  }
}

resource "aws_s3_bucket" "public_read_bucket" {
  bucket = "my-public-read-bucket"

}

output "azs" {
  value = data.aws_availability_zones.available.names
}

output "iam_policy" {
  value = data.aws_iam_policy_document.static-web.json
  
}

output "ubuntu_name_data" {
  value = data.aws_ami.ubuntu
}

output "aws_caller_identity" {
  value = data.aws_caller_identity.current
}

output "aws_region" {
  value = data.aws_region.current
}

output "aws_vpc_id" {
  value = data.aws_vpc.prod_vpc.id
}


# Multi Region 사용시
# output "ubuntu_name_data_us" {
#   value = data.aws_ami.ubuntu_us
# }

resource "aws_instance" "web" {
  ami                         = data.aws_ami.ubuntu.id
  associate_public_ip_address = true
  instance_type               = "t3.micro"

  #  EC2의 OS가 설치되는 기본 디스크 설정
  root_block_device {
    delete_on_termination = true
    volume_size           = 10
    volume_type           = "gp3"
  }
}
 