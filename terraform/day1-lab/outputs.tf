output "instance_public_ip" {
  description = "Public IP of the web server"
  value       = aws_instance.day1-webserver.public_ip
}
