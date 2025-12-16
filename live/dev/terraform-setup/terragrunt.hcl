include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "git::https://github.com/marmal88/home-cloud-aws-modules.git//modules/iam-attach?ref=aws-0.0.1b1"
}

locals {
  environment_inputs = read_terragrunt_config(find_in_parent_folders("environment.hcl")).inputs
  environment_aws_role = local.environment_inputs.aws_role
}

inputs = {
  role_name  = local.environment_aws_role
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}
