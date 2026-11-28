output "instance_id" {
  description = "ID of the created EC2 instance"
  value       = aws_instance.web.id
}

output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.web.public_ip
}

output "pem_file_path" {
  description = "Path where the generated .pem private key is saved"
  value       = abspath(local_sensitive_file.pem_file.filename)
}

output "ssh_command" {
  description = "Command to SSH into the EC2 instance"
  value       = "ssh -i ${abspath(local_sensitive_file.pem_file.filename)} ubuntu@${aws_instance.web.public_ip}"
}
