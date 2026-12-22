terraform {
    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = "5.37.0"
      }
    }
}

# 할당된 resource는 unique 해야한다. ex) my_bucket을 또 생성해선 x
resource "aws_s3_bucket" "my_bucket" {
    bucket = "my-sample-bucket"
}

# 이미 존재하는 인프라
data "aws_s3_bucket" "my_external_bucket" {
    bucket =  "not-managed-by-us"
}

# 외부의 입력값
variable "my_variable" {
    type = string
    description = "My variable used to set bucket name"
    default = "my_default_bucket_name"

}

# 밖으로 나가는 값
output "bucket_id" {
    value = local.local_example
}

# local workspace에서만 돌아가는 값
locals {
    local_example = "This is a local variable"    
}

module "my_module" {   
    source = "./module-example"
}