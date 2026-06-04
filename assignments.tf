# Build the cartesian product: each assignment is (group, permission_set, account)
locals {
  # platform_admins get AdminAccess in every account
  admin_assignments = [
    for k, account_id in var.account_ids : {
      key                = "admin-${k}"
      group_id           = aws_identitystore_group.this["platform_admins"].group_id
      permission_set_arn = module.ps_admin.permission_set_arn
      account_id         = account_id
    }
  ]

  # developers get PowerUser in dev only
  dev_assignments = [{
    key                = "dev-poweruser"
    group_id           = aws_identitystore_group.this["developers"].group_id
    permission_set_arn = module.ps_poweruser.permission_set_arn
    account_id         = var.account_ids["dev"]
  }]

  # auditors get ReadOnly everywhere
  auditor_assignments = [
    for k, account_id in var.account_ids : {
      key                = "audit-${k}"
      group_id           = aws_identitystore_group.this["auditors"].group_id
      permission_set_arn = module.ps_readonly.permission_set_arn
      account_id         = account_id
    }
  ]

  # billing in mgmt only
  billing_assignments = [{
    key                = "billing-mgmt"
    group_id           = aws_identitystore_group.this["billing"].group_id
    permission_set_arn = module.ps_billing.permission_set_arn
    account_id         = var.account_ids["mgmt"]
  }]

  all_assignments = concat(
    local.admin_assignments,
    local.dev_assignments,
    local.auditor_assignments,
    local.billing_assignments,
  )
}

resource "aws_ssoadmin_account_assignment" "this" {
  for_each = { for a in local.all_assignments : a.key => a }

  instance_arn       = var.instance_arn
  permission_set_arn = each.value.permission_set_arn

  principal_id   = each.value.group_id
  principal_type = "GROUP"

  target_id   = each.value.account_id
  target_type = "AWS_ACCOUNT"

  # Avoid race condition where the assignment is created before the
  # permission set's policies are fully provisioned.
  depends_on = [
    module.ps_admin,
    module.ps_poweruser,
    module.ps_readonly,
    module.ps_billing,
    module.ps_network_engineer,
  ]
}