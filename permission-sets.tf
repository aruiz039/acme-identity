module "ps_admin" {
  source = "git::https://github.com/aruiz039/acme-terraform-modules.git//modules/permission-set?ref=v0.1.0"

  name             = "AdministratorAccess"
  description      = "Full admin"
  instance_arn     = var.instance_arn
  session_duration = "PT4H"

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AdministratorAccess",
  ]
}

module "ps_poweruser" {
  source = "git::https://github.com/aruiz039/acme-terraform-modules.git//modules/permission-set?ref=v0.1.0"

  name             = "PowerUserAccess"
  description      = "Everything except IAM management"
  instance_arn     = var.instance_arn
  session_duration = "PT4H"

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/PowerUserAccess",
  ]
}

module "ps_readonly" {
  source = "git::https://github.com/aruiz039/acme-terraform-modules.git//modules/permission-set?ref=v0.1.0"

  name             = "ReadOnlyAccess"
  description      = "Read-only"
  instance_arn     = var.instance_arn
  session_duration = "PT8H"

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/ReadOnlyAccess",
  ]
}

module "ps_billing" {
  source = "git::https://github.com/aruiz039/acme-terraform-modules.git//modules/permission-set?ref=v0.1.0"

  name             = "BillingViewer"
  description      = "Billing read-only"
  instance_arn     = var.instance_arn
  session_duration = "PT4H"

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/job-function/Billing",
    "arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess",
  ]
}

module "ps_network_engineer" {
  source = "git::https://github.com/aruiz039/acme-terraform-modules.git//modules/permission-set?ref=v0.1.0"

  name             = "NetworkEngineer"
  description      = "Scoped to networking resources"
  instance_arn     = var.instance_arn
  session_duration = "PT4H"

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonVPCFullAccess",
  ]

  inline_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "TGWAccess"
        Effect = "Allow"
        Action = [
          "ec2:*TransitGateway*",
          "ec2:DescribeRouteTables",
          "ec2:CreateRoute",
          "ec2:DeleteRoute",
          "ec2:ReplaceRoute",
          "ram:*",
        ]
        Resource = "*"
      },
      {
        Sid      = "Route53Access"
        Effect   = "Allow"
        Action   = ["route53:*", "route53resolver:*"]
        Resource = "*"
      },
    ]
  })
}