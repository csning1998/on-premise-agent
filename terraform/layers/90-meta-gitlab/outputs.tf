
output "repository_ssh_url" {
  description = "SSH URL of the repository"
  value       = module.provisioner_gitlab_project.repository_ssh_url
}

output "project_id" {
  description = "The ID of the GitLab project"
  value       = module.provisioner_gitlab_project.project_id
}
