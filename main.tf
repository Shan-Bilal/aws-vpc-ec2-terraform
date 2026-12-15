module "vpc" {
  source = "./modules/vpc"

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  flow_logs_bucket_arn = var.flow_logs_bucket_arn
  azs                  = var.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "compute" {
  source = "./modules/compute"

  project_name               = var.project_name
  vpc_id                     = module.vpc.vpc_id
  public_subnet_ids          = module.vpc.public_subnet_ids
  private_subnet_ids         = module.vpc.private_subnet_ids
  certificate_arn            = var.certificate_arn
  allowed_client_cidr        = var.allowed_client_cidr
  alb_logs_bucket            = var.alb_logs_bucket
  enable_deletion_protection = var.enable_deletion_protection
}
