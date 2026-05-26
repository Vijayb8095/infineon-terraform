
module "vpc" {
  source         = "./vpc"
  TAGS           = var.TAGS
  ENVIRONMENT    = var.ENVIRONMENT
  AWS_REGION     = var.AWS_REGION
  
}

module "bastion-host" {
  source = "./bastion-host"

  AWS_REGION     = var.AWS_REGION
  ENVIRONMENT    = var.ENVIRONMENT
  TAGS           = var.TAGS

  vpc_id         = module.vpc.vpc_id
  public_subnet1 = module.vpc.public_subnet_1_id
  
}

module "token-rds-db" {
  source            = "./token-rds-db"
  AWS_REGION        = var.AWS_REGION
  ENVIRONMENT       = var.ENVIRONMENT
  tags              = var.TAGS

  bucket_name       = var.bucket_name
  acl               = var.acl

  vpc_id            = module.vpc.vpc_id
  token_private_subnet_ids = module.vpc.token_private_subnet_ids

  db_name           = var.token_db_name
  db_username       = var.token_db_username
  db_password       = var.token_db_password
  allowed_cidrs     = ["172.20.0.0/16"] # adjust if needed
}

module "wallet-rds-db" {
  source            = "./wallet-rds-db"
  AWS_REGION        = var.AWS_REGION
  ENVIRONMENT       = var.ENVIRONMENT
  tags              = var.TAGS

  bucket_name       = var.bucket_name
  acl               = var.acl

  vpc_id            = module.vpc.vpc_id
  wallet_private_subnet_ids = module.vpc.wallet_private_subnet_ids

  db_name           = var.wallet_db_name
  db_username       = var.wallet_db_username
  db_password       = var.wallet_db_password
  allowed_cidrs     = ["172.20.0.0/16"] # adjust if needed
}

module "ecr" {
  source = "./ecr"  

  AWS_REGION     = var.AWS_REGION
  ENVIRONMENT    = var.ENVIRONMENT
  tags           = var.TAGS
}

module "ifx_token_eks" {
  source = "./ifx_token_eks"

  AWS_REGION               = var.AWS_REGION
  ENVIRONMENT              = var.ENVIRONMENT
  TAGS                     = var.TAGS
  KMS_KEY                  = var.KMS_KEY
  TOKEN_PRIVATE_SUBNET_IDS  = [
    module.vpc.token_private_subnet_1_id,
    module.vpc.token_private_subnet_2_id
  ]
  vpc_id                   = module.vpc.vpc_id
}

module "ifx_wallet_eks" {
  source = "./ifx_wallet_eks"  

  AWS_REGION               = var.AWS_REGION
  ENVIRONMENT              = var.ENVIRONMENT
  TAGS                     = var.TAGS
  KMS_KEY                  = var.KMS_KEY

  WALLET_PRIVATE_SUBNET_IDS = [
    module.vpc.wallet_private_subnet_1_id,
    module.vpc.wallet_private_subnet_2_id
  ]

  vpc_id                   = module.vpc.vpc_id
  
}


