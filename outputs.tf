# output "ec2_public_ip" {
#   value = aws_instance.my_instance_ec2[*].public_ip
# }

# output "ec2_public_dns" {
#     value = aws_instance.my_instance_ec2[*].public_dns
# }

# output "ec2_pvt_ip" {
#     value = aws_instance.my_instance_ec2[*].private_ip
# }

# output "ec2_pvt_dns" {
#   value = aws_instance.my_instance_ec2[*].private_dns
# }

output "ec2_public_ip" {
    value = [
        for key in aws_instance.my_instance_ec2 : key.public_ip
    ] 
}

output "ec2_public_dns" {
    value = [
        for dns in aws_instance.my_instance_ec2 : dns.public_dns
    ]  
}

output "ec2_pvt_ip" {
    value = [
        for ip in aws_instance.my_instance_ec2 : ip.private_ip
    ]
}

output "ec2_pvt_dns"{
    value = [
        for dns in aws_instance.my_instance_ec2 : dns.private_dns
    ]
  
}