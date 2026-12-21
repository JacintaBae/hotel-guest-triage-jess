variable "region" {
  description = "AWS region for everything in this project."
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Short project name. Every role name starts with it, which the IAM scoping relies on."
  type        = string
  default     = "hotel-triage"
}

variable "github_repository" {
  description = "GitHub repository in owner/name form"
  type        = string
  default     = "JacintaBae/hotel-guest-triage-jess"
}


variable "create_github_oidc_provider" {
  description = "Set to false if your account already has the GitHub OIDC provider (only one is allowed per account)."
  type        = bool
  default     = false
}
