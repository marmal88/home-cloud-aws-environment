include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "git::https://github.com/marmal88/home-cloud-aws-modules.git//modules/iam-attach?ref=0.0.1b1"
}

locals {
  aws_region          = "eu-west-2"
  terraform_role_arn  = "arn:aws:iam::123456789012:role/terraform-role"
}

inputs = {
  role_name  = "terraform-role-prod"
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}
