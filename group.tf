locals {
  groups = {
    platform_admins = {
      display_name = "PlatformAdmins"
      description  = "Full admin across all accounts"
    }
    developers = {
      display_name = "Developers"
      description  = "PowerUser in dev"
    }
    auditors = {
      display_name = "ReadOnlyAuditors"
      description  = "Read-only across all accounts"
    }
    billing = {
      display_name = "BillingViewers"
      description  = "Billing dashboards in mgmt only"
    }
  }
}

resource "aws_identitystore_group" "this" {
  for_each = local.groups

  identity_store_id = var.identity_store_id
  display_name      = each.value.display_name
  description       = each.value.description
}

# Add yourself to platform_admins
resource "aws_identitystore_group_membership" "admin_in_platform_admins" {
  identity_store_id = var.identity_store_id
  group_id          = aws_identitystore_group.this["platform_admins"].group_id
  member_id         = aws_identitystore_user.admin.user_id
}