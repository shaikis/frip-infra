# Desgin to Implement
# Composite order (dor-request v2): 3 components, created in this order: vpc_name_dev_vpc -> alb_name_app_dev_alb -> app_asg_name_app_dev_app_asg. Roll back in reverse order.

module "vpc_name_dev_vpc" {
  source                = "git::https://github.com/shaikis/golden_modules.git//tf-aws-vpc?ref=233d9e598b23d99e2b6d9fb88540a84b3379c1c7"
  availability_zones    = ["us-east-1a", "us-east-1b"]
  cidr_block            = "10.51.0.0/16"
  database_subnet_cidrs = ["10.51.128.0/19", "10.51.160.0/19"]
  name                  = "dev-vpc"
  owner                 = "ismail"
  private_subnet_cidrs  = ["10.51.64.0/19", "10.51.96.0/19"]
  public_subnet_cidrs   = ["10.51.0.0/19", "10.51.32.0/19"]
  tags = {
    "owner"     = "ismail"
    "cost_code" = "c001"
  }
}

module "alb_name_app_dev_alb" {
  source = "git::https://github.com/shaikis/golden_modules.git//tf-aws-alb?ref=233d9e598b23d99e2b6d9fb88540a84b3379c1c7"
  name   = "app-dev-alb"
  owner  = "ismail"
  tags = {
    "owner"     = "ismail"
    "cost_code" = "c001"
  }
  subnets = module.vpc_name_dev_vpc.public_subnet_ids_list
  vpc_id  = module.vpc_name_dev_vpc.vpc_id
}

module "app_asg_name_app_dev_app_asg" {
  source                                  = "git::https://github.com/shaikis/golden_modules.git//tf-aws-asg?ref=233d9e598b23d99e2b6d9fb88540a84b3379c1c7"
  instance_refresh_checkpoint_percentages = ["20", "50", "100"]
  max_size                                = 2
  min_size                                = 2
  name                                    = "app-dev-app-asg"
  owner                                   = "ismail"
  tags = {
    "owner"     = "ismail"
    "cost_code" = "c001"
  }
  vpc_zone_identifier = module.vpc_name_dev_vpc.private_subnet_ids_list
}
