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
  description = "GitHub repository allowed to assume the pipeline roles, in owner/name form. No default on purpose: the wrong value trusts someone else's repo."
  type        = string
  default = "JacintaBae/hotel-guest-triage-jess"

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$", var.github_repository))
    error_message = "Use the owner/name form, for example my-org/hotel-guest-triage."
  }
}

variable "create_github_oidc_provider" {
  description = "Set to false if your account already has the GitHub OIDC provider (only one is allowed per account)."
  type        = bool
  default     = false
}
