variable "ec2_instance_type" {
    default = "t3.micro"
    type = string
}

# variable "ec2_root_storage_size" {
#     default = 20
#     type = number
# }

variable "ec2_default_root_storage_size" {
    default = 10
    type = number
}

variable "ec2_ami_id" {
    default = "ami-0aba19e56f3eaec05"
    type = string
}

variable "ec2_root_volume_type" {
    default = "gp3"
    type = string
}

//conditional meta-arg
variable "env" {
    default = "dev"
    type = string
  
}