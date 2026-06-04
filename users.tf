resource "aws_identitystore_user" "admin" {
  identity_store_id = var.identity_store_id

  user_name    = var.admin_user.user_name
  display_name = var.admin_user.display_name

  name {
    given_name  = var.admin_user.given_name
    family_name = var.admin_user.family_name
  }

  emails {
    value   = var.admin_user.email
    type    = "work"
    primary = true
  }
}

output "admin_user_id" {
  value = aws_identitystore_user.admin.user_id
}