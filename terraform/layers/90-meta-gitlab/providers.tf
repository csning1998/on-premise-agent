
terraform {
  required_version = ">= 1.14.0"
  required_providers {
    gitlab = {
      source  = "gitlabhq/gitlab"
      version = "19.2.0"
    }
  }
  # State and lock URLs are supplied via TF_HTTP_ADDRESS, TF_HTTP_LOCK_ADDRESS,
  # and TF_HTTP_UNLOCK_ADDRESS to avoid hardcoding the GitLab project ID in HCL.
  backend "http" {
    lock_method    = "POST"
    unlock_method  = "DELETE"
    retry_wait_min = 5
  }
}

provider "gitlab" {
  token = var.gitlab_token
}
