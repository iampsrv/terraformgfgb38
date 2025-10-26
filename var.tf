# variable "aws_ami" {
#   description = "The AMI ID to use for the instances"
#   type        = string
#   default     = "ami-0360c520857e3138f"
# }

# variable "instance_type" {
#   type        = string
#   description = "EC2 instance type for the web server"
#   default     = "t2.micro"
# }

# output "instance1_public_ip" {
#   value       = aws_instance.instance1.public_ip
#   description = "The public IP address of the instance1."
#   sensitive   = false # Set to true for sensitive data like passwords
# }

# output "instance2_public_ip" {
#   value       = aws_instance.instance2.public_ip
#   description = "The public IP address of the instance2."
#   sensitive   = false # Set to true for sensitive data like passwords
# }