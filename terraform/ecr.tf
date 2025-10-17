resource "aws_ecr_repository" "app" {
  name                 = "hello-fargate"
  image_tag_mutability = "MUTABLE"
  tags = { Name = "hello-fargate-ecr" }
}

resource "aws_ecr_repository_policy" "policy" {
  repository = aws_ecr_repository.app.name
  policy     = data.aws_iam_policy_document.ecr_policy.json
}

data "aws_iam_policy_document" "ecr_policy" {
  statement {
    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
    actions   = ["ecr:BatchCheckLayerAvailability","ecr:GetDownloadUrlForLayer","ecr:BatchGetImage"]
    resources = ["*"]
    effect    = "Allow"
  }
}
