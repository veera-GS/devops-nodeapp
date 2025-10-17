resource "aws_eks_cluster" "this" {
  name     = var.cluster_name
  role_arn = aws_iam_role.eks_cluster_role.arn

  vpc_config {
    subnet_ids = [aws_subnet.public_a.id, aws_subnet.public_b.id]
  }

  # Optional: enable OIDC provider automatically via aws_eks_addon? We don't need separate OIDC here for Fargate.
  depends_on = [aws_iam_role_policy_attachment.cluster_AmazonEKSClusterPolicy]
}

resource "aws_eks_fargate_profile" "fargate" {
  cluster_name           = aws_eks_cluster.this.name
  fargate_profile_name   = "${var.cluster_name}-profile"
  pod_execution_role_arn = aws_iam_role.eks_fargate_pod_execution.arn
  subnet_ids             = [aws_subnet.public_a.id, aws_subnet.public_b.id]

  selector {
    namespace = "fargate"
    # Leave label empty: namespace selector is enough; you can add labels if you want
  }

  depends_on = [aws_eks_cluster.this]
}
