
variable "repository_name" {
  description = "The name of the repository"
  type        = string
  default     = "on-premise-agent"
}

variable "repository_description" {
  description = "Description of the repository"
  type        = string
}

variable "visibility" {
  description = "Visibility of the project. Can be 'public', 'private', or 'internal'."
  type        = string
  default     = "public"

  validation {
    condition     = contains(["public", "private", "internal"], var.visibility)
    error_message = "The visibility must be one of: public, private, or internal."
  }
}

variable "gitlab_token" {
  description = "GitLab Personal Access Token with api scope"
  type        = string
  sensitive   = true
}

variable "gitlab_terraform_state_base" {
  description = "Specifies the GitLab Terraform state API URL of parent-group-governance hosting group-topology, without a trailing slash."
  type        = string

  validation {
    condition     = can(regex("^https://[^/]+/.+/projects/[0-9]+/terraform/state$", var.gitlab_terraform_state_base))
    error_message = "gitlab_terraform_state_base must match https://<host>/<api path>/projects/<project ID>/terraform/state."
  }
}
