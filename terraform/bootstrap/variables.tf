variable "repo_url" {
  description = "Git repository Argo CD deploys from"
  type        = string
}

variable "team" {
  description = "Team name - used for the namespace and the Application"
  type        = string
  default     = "tf-web"
}
