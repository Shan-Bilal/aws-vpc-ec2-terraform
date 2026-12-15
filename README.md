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
