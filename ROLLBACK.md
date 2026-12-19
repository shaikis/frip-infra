# SCRUM-15 rollback

Modules are removed in reverse order of creation. Check first that nothing outside this repo uses the ALB, the ASG or the VPC subnets.

1. Remove module "app_asg_name_app_dev_app_asg" from `scrum_15.tf` (destroys what it created) and apply.
2. Remove module "alb_name_app_dev_alb" from `scrum_15.tf` (destroys what it created) and apply.
3. Remove module "vpc_name_dev_vpc" from `scrum_15.tf` (destroys what it created) and apply.
4. Alternatively, revert the commit that added `scrum_15.tf` and `ROLLBACK.md`, then review the plan. It must show only the three modules being destroyed, in the order above.
5. Before each apply, confirm the plan lists only resources from the module being removed, and that no instances, targets or other resources still depend on the VPC subnets.
