
module "provisioner_gitlab_project" {
  source  = "gitlab.com/csning1998-lab/provisioner-gitlab-project/gitlab"
  version = "0.2.0"

  name         = var.repository_name
  description  = var.repository_description
  visibility   = var.visibility
  namespace_id = tonumber(data.terraform_remote_state.group_topology.outputs.subgroup_ids["personal"])

  only_allow_merge_if_pipeline_succeeds = true
}

moved {
  from = module.baseline.gitlab_project.this
  to   = module.provisioner_gitlab_project.gitlab_project.this
}

moved {
  from = module.baseline.gitlab_branch_protection.main
  to   = module.provisioner_gitlab_project.gitlab_branch_protection.main
}
