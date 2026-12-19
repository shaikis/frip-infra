mock_provider "aws" {}

run "vpc_cidr" {
  command = plan

  assert {
    condition     = module.vpc_name_dev_vpc.aws_vpc.this.cidr_block == "10.51.0.0/16"
    error_message = "The order asked for the VPC CIDR 10.51.0.0/16."
  }

  assert {
    condition     = module.vpc_name_dev_vpc.aws_vpc.this.tags["Name"] == "dev-vpc"
    error_message = "The order asked for the VPC name dev-vpc."
  }
}

run "public_subnets" {
  command = plan

  assert {
    condition     = length(module.vpc_name_dev_vpc.aws_subnet.public) == 2
    error_message = "The order asked for 2 public subnets (one per availability zone)."
  }

  assert {
    condition     = module.vpc_name_dev_vpc.aws_subnet.public["us-east-1a"].cidr_block == "10.51.0.0/19"
    error_message = "The order asked for public subnet 10.51.0.0/19 in us-east-1a."
  }

  assert {
    condition     = module.vpc_name_dev_vpc.aws_subnet.public["us-east-1b"].cidr_block == "10.51.32.0/19"
    error_message = "The order asked for public subnet 10.51.32.0/19 in us-east-1b."
  }
}

run "private_subnets" {
  command = plan

  assert {
    condition     = length(module.vpc_name_dev_vpc.aws_subnet.private) == 2
    error_message = "The order asked for 2 private subnets (one per availability zone)."
  }

  assert {
    condition     = module.vpc_name_dev_vpc.aws_subnet.private["us-east-1a"].cidr_block == "10.51.64.0/19"
    error_message = "The order asked for private subnet 10.51.64.0/19 in us-east-1a."
  }

  assert {
    condition     = module.vpc_name_dev_vpc.aws_subnet.private["us-east-1b"].cidr_block == "10.51.96.0/19"
    error_message = "The order asked for private subnet 10.51.96.0/19 in us-east-1b."
  }
}

run "database_subnets" {
  command = plan

  assert {
    condition     = length(module.vpc_name_dev_vpc.aws_subnet.database) == 2
    error_message = "The order asked for 2 database subnets (one per availability zone)."
  }

  assert {
    condition     = module.vpc_name_dev_vpc.aws_subnet.database["us-east-1a"].cidr_block == "10.51.128.0/19"
    error_message = "The order asked for database subnet 10.51.128.0/19 in us-east-1a."
  }

  assert {
    condition     = module.vpc_name_dev_vpc.aws_subnet.database["us-east-1b"].cidr_block == "10.51.160.0/19"
    error_message = "The order asked for database subnet 10.51.160.0/19 in us-east-1b."
  }
}

run "required_tags" {
  command = plan

  assert {
    condition     = module.vpc_name_dev_vpc.aws_vpc.this.tags["owner"] == "ismail" && module.vpc_name_dev_vpc.aws_vpc.this.tags["cost_code"] == "c001"
    error_message = "The order asked for tags owner=ismail and cost_code=c001 on the VPC."
  }

  assert {
    condition     = alltrue([for s in values(module.vpc_name_dev_vpc.aws_subnet.public) : s.tags["owner"] == "ismail" && s.tags["cost_code"] == "c001"])
    error_message = "The order asked for tags owner=ismail and cost_code=c001 on every public subnet."
  }

  assert {
    condition     = alltrue([for s in values(module.vpc_name_dev_vpc.aws_subnet.private) : s.tags["owner"] == "ismail" && s.tags["cost_code"] == "c001"])
    error_message = "The order asked for tags owner=ismail and cost_code=c001 on every private subnet."
  }

  assert {
    condition     = alltrue([for s in values(module.vpc_name_dev_vpc.aws_subnet.database) : s.tags["owner"] == "ismail" && s.tags["cost_code"] == "c001"])
    error_message = "The order asked for tags owner=ismail and cost_code=c001 on every database subnet."
  }
}
