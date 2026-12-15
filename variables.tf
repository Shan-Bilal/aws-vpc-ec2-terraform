variable "aws_region" {
  description = "AWS deployment region (Frankfurt)"
  type        = string
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Project identifier"
  type        = string
  default     = "shan-aws-platform"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "azs" {
  description = "Availability Zones in eu-central-1"
  type        = list(string)
  default     = ["eu-central-1a", "eu-central-1b"]
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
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

variable "flow_logs_bucket_arn" {
  description = "ARN of an existing S3 bucket authorized for VPC flow log delivery"
  type        = string
}
