# AWS VPC and EC2 Auto Scaling with Terraform

This demo defines a VPC with public and private subnets, a public Application
Load Balancer, and an EC2 Auto Scaling group in the private subnets. It uses
separate Terraform modules for networking and compute.

## Validate without AWS credentials

With Terraform 1.14.6, run these commands from the repository root:

```sh
terraform fmt -check -recursive -diff
terraform init -backend=false -input=false -lockfile=readonly
terraform validate -no-color
```

GitHub Actions runs the same checks. They don't create cloud resources or
verify a live deployment. A real plan requires AWS credentials and reads
the Amazon Linux AMI data source. Review the plan before applying: NAT,
load balancing, and instances can incur AWS charges.

## Before a live demo

Supply `certificate_arn` (issued ACM certificate in the same AWS region), `allowed_client_cidr` (your source IPv4 /32 is recommended), `alb_logs_bucket` (same-region S3 bucket with SSE-S3 and a policy allowing the ALB log delivery service to write under `alb/AWSLogs/<account-id>/`), and `flow_logs_bucket_arn` (S3 bucket authorized for VPC flow log delivery). Use private buckets and set suitable retention. Point a DNS record that matches the certificate at the ALB hostname and use HTTPS. There is deliberately no port-80 listener or redirect. Backend HTTP is only from the ALB security group and serves a static demo page on private instances; use end-to-end TLS for sensitive traffic. WAF is not included in this CIDR-restricted demo; attach a Web ACL before expanding access. ALB, NAT, instances, and log storage can incur charges. Before intentional teardown, apply `enable_deletion_protection=false`, then destroy. No deployment is needed for CI.
