output "vpc_id" {
  description = "Created VPC ID"
  value       = module.vpc.vpc_id
}

output "alb_endpoint" {
  description = "ALB DNS hostname; create a DNS record matching your certificate"
  value       = module.compute.alb_dns_name
}
