output "server_ip" {
  description = "Public IP address of EC2 server"
  value       = aws_instance.app_server.public_ip
}
