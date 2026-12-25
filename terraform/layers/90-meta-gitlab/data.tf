
data "terraform_remote_state" "group_topology" {
  backend = "http"
  config = {
    address  = "${var.gitlab_terraform_state_base}/group-topology"
    username = "oauth2"
    password = var.gitlab_token
  }
}
