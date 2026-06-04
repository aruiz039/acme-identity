variable "instance_arn" {
  type        = string
  description = "IAM Identity Center instance ARN"
}

variable "identity_store_id" {
  type        = string
  description = "Identity Store ID"
}

variable "account_ids" {
  type        = map(string)
  description = "Map of account short names to account IDs"
}

variable "admin_user" {
  type = object({
    user_name    = string
    given_name   = string
    family_name  = string
    display_name = string
    email        = string
  })
  description = "The first admin user (you)"
}

variable "modules_repo" {
  type        = string
  default     = "git::https://github.com/<YOUR_GH_ORG>/acme-terraform-modules.git"
  description = "Module repo URL"
}

variable "modules_ref" {
  type        = string
  default     = "v0.1.0"
  description = "Module repo version tag"
}