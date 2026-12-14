
output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.k8s_host.id
}

output "public_ip" {
  description = "EC2 public IPv4 address"
  value       = aws_instance.k8s_host.public_ip
}

output "debian_ami_id" {
  description = "Selected Debian 12 AMI"
  value       = data.aws_ami.debian12.id
}

output "instance_type" {
  description = "EC2 instance type"
  value       = aws_instance.k8s_host.instance_type
}
