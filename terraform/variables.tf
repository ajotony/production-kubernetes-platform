variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "project resource naming prefix"
  type        = string
  default     = "production-kubernetes-platform"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "m7i-flex.large"
}

variable "root_volume_size" {
  description = "EC2 root volume size in Gb"
  type        = number
  default     = 30
}

variable "ssh_allowed_cidr" {
  description = "Your public IP in CIDR notation"
  type        = string
}

variable "availability_zone" {
  description = "AWS Availability Zone for the Kubernetes host"
  type        = string
  default     = "us-east-1a"
}