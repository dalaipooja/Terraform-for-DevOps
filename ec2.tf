#key pair
resource aws_key_pair my-ec2-key {
    key_name = "terra-key-ec2"
    public_key = file("terra-key-ec2.pub")
}

#VPC & Security Grp
resource aws_default_vpc default {
#   tags = {
#     Name = "Default VPC"
#   }
}

resource aws_security_group my_security_grp {
    name="automate-sg"
    description="this will add TF generated sg"
    vpc_id= aws_default_vpc.default.id  #interpolation

#inbound rules
ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH open"
}

ingress {
    from_port = 8000
    to_port = 8000
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "flask app"
}

ingress{
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP open"
}

#outbound rules
egress{
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all access"
}

tags = {
  Name = "automate-sg"
}
}


#ec2 instance
resource "aws_instance" "my_instance_ec2" {
    # count = 2
    for_each = tomap({
        chunnu1 = "t3.micro",
        munnu1 = "t3.micro"
    })

    depends_on = [ aws_security_group.my_security_grp, aws_key_pair.my-ec2-key]
    key_name = aws_key_pair.my-ec2-key.key_name
    vpc_security_group_ids = [aws_security_group.my_security_grp.id]
   #security_groups = [aws_security_group.my_security_grp.name]
    # instance_type = var.ec2_instance_type
    instance_type = each.value
    ami = var.ec2_ami_id    
    user_data = file("install_ngnix.sh")

    root_block_device {
    #   volume_size = var.ec2_root_storage_size
    volume_size = var.env == "prd" ? 20 : var.ec2_default_root_storage_size
    volume_type = var.ec2_root_volume_type
    }

    tags = {
    # Name = "gadhatance"
    Name = each.key
    Environment = var.env
}
}


  
