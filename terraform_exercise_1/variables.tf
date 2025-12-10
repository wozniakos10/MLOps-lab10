# variables.tf

variable "github_token" {
  description = "GitHub Personal Access Token"
  type        = string
  sensitive   = true # Marks this variable as sensitive, preventing it from appearing in logs and console output
}

variable "repository_name" {
  description = "Name of the GitHub repository to create"
  type        = string
  default     = "terraform-managed-repo"
}

variable "repository_description" {
  description = "Description of the GitHub repository"
  type        = string
  default     = "Repository managed by Terraform"
}


variable "publicly_visible"{
  description = "Whether the repository should be publicly visible"
  type        = bool
  default     = false
}

variable "exercsise_number" {
  description = "The exercise number for naming resources"
  type        = number
  default     = 1
}