terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}



# data "aws_ami" "ubuntu" {
#   most_recent = true

#   filter {
#     name   = "name"
#     values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
#   }

#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }

#   owners = ["099720109477"] # Canonical
# }

module "myec2module" {
  source = "./myec2module"
  instance_type_mod="t2.micro"
  ami_id_mod="ami-053b0d53c279acc90"
  name="myec2mod"
  name_sg = "mysgmod"
  customport = 8080
}

module "myec2modulepub" {
  source  = "iampsrv/myec2module/pranjal"
  version = "1.0.0"
  instance_type_mod="t2.micro"
  ami_id_mod="ami-053b0d53c279acc90"
  name="myec2publishmod"
  name_sg = "mysgpublishmod"
  # insert the 4 required variables here
}

module "batch38" {
  source  = "iampsrv/batch38/pranjal"
  version = "1.0.0"
  instance_type_mod="t2.micro"
  ami_id_mod="ami-053b0d53c279acc90"
  name="myec2batch38pubmod"
  name_sg = "mysgbatch38pubmod"
  customport = 8080
}

terraform { 
  cloud { 
    
    organization = "gfgbatch38" 

    workspaces { 
      name = "myworkspace" 
    } 
  } 
}


# terraform {
#   backend "remote" {
#     hostname = "app.terraform.io"
#     organization = "gfgbatch38"

#     workspaces {
#       name = "myworkspace"
#     }
#   }
# }

# terraform {
#   backend "local" {
#     path = "terraform.tfstate"
#   }
# }


variable "AWS_ACCESS_KEY" { }
variable "AWS_SECRET_KEY" { }