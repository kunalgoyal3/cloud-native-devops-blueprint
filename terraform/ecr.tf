

resource "aws_ecr_repository" "new-project" {

  name         = "new-project"
  force_delete = true


  image_scanning_configuration {
    scan_on_push = true
  }
}



output "ecr_url" {
  value = aws_ecr_repository.new-project.repository_url

}
