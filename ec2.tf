# resource "aws_instance" "instance1" {
#   ami                         = var.aws_ami
#   instance_type               = var.instance_type
#   subnet_id                   = aws_subnet.mypublicsubnet1.id
#   associate_public_ip_address = true
#   iam_instance_profile        = "batch38s3ec2"
#   key_name                    = "batch38devops"
#   user_data                   = file("start.sh")
#   vpc_security_group_ids      = [aws_security_group.mysg.id]
#   tags = {
#     Name = "myec2instance1"
#   }
# }

# resource "aws_instance" "instance2" {
#   ami                         = var.aws_ami
#   instance_type               = var.instance_type
#   subnet_id                   = aws_subnet.mypublicsubnet2.id
#   associate_public_ip_address = true
#   iam_instance_profile        = "batch38s3ec2"
#   key_name                    = "batch38devops"
#   user_data                   = file("start.sh")
#   vpc_security_group_ids      = [aws_security_group.mysg.id]
#   tags = {
#     Name = "myec2instance2"
#   }
# }