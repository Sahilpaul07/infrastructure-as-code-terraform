output "vpc_id" { value = aws_vpc.lab.id }
output "public_subnet_id" { value = aws_subnet.public.id }
output "private_subnet_id" { value = aws_subnet.private.id }
output "web_server_public_ip" {
  description = "Public IP of the web server"
  value       = aws_instance.web.public_ip
}



# TODO: output web public IP after implementing aws_instance.web
