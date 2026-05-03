output "public_ip" {
  value = aws_eip.eip.public_ip
}

output "private_ip" {
  value = aws_eip.eip.private_ip
}

output "instance_id" {
  value = aws_instance.server.id
}

output "instance_ssm_command" {
  value = "aws ssm start-session --target ${aws_instance.server.id}"
}
