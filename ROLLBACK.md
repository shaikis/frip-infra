# SCRUM-15 rollback

1. Before you start, check that nothing outside this change uses the VPC, subnets, ALB or ASG (for example other stacks that read these resources).
2. Remove module "app_asg_name_app_dev_app_asg" from `scrum_15.tf` (destroys what it created) and apply.
3. Remove module "alb_name_app_dev_alb" from `scrum_15.tf` (destroys what it created) and apply.
4. Remove module "vpc_name_dev_vpc" from `scrum_15.tf` (destroys what it created) and apply.
5. Or revert the commit that added `scrum_15.tf`, and review the plan. It must show only the three modules being removed, in this reverse order of dependency.
