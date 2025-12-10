resource "aws_ecr_repository" "ecr_repo" {
  name                 = "mlops_lab10_repository-${var.exercsise_number}"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }
}