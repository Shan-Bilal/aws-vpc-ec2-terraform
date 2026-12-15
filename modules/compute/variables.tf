variable "project_name" {
  description = "Project prefix for resource naming"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where compute resources will live"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the Application Load Balancer"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for the EC2 Auto Scaling Group"
  type        = list(string)
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "certificate_arn" {
  description = "ARN of an issued ACM certificate in the deployment region"
  type        = string
}

variable "allowed_client_cidr" {
  description = "Source IPv4 CIDR permitted to use the demo"
  type        = string
  validation {
    condition     = can(cidrnetmask(var.allowed_client_cidr)) && try(tonumber(split("/", var.allowed_client_cidr)[1]) >= 24, false)
    error_message = "Provide a valid IPv4 CIDR with a prefix between /24 and /32."
  }
}

variable "alb_logs_bucket" {
  description = "Existing same-region S3 bucket authorized for ALB access logs"
  type        = string
}

variable "enable_deletion_protection" {
  description = "Disable only for deliberate ALB teardown"
  type        = bool
  default     = true
}
