# resource "aws_instance" "web" {
#   ami                         = "ami-089715736c22fa0b4"
#   associate_public_ip_address = true
#   instance_type               = "t3.micro"
#   subnet_id                   = aws_subnet.public.id

#   EC2의 OS가 설치되는 기본 디스크 설정
#   root_block_device {
#     delete_on_termination = true
#     volume_size           = 10
#     volume_type           = "gp3"
#   }
# }