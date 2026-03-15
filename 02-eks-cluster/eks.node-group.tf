resource "aws_eks_node_group" "this" {
  cluster_name    = aws_eks_cluster.this.name
  node_role_arn   = aws_iam_role.workshop-tf-eks_cluster_ng.arn
  subnet_ids      = data.aws_subnets.private.ids
  node_group_name = "workshop-tf-node-group"
  capacity_type   = "ON_DEMAND"
  instance_types  = ["t3.medium"]

  scaling_config {
    desired_size = 2
    max_size     = 2
    min_size     = 2
  }

  update_config {
    max_unavailable = 1
  }

  depends_on = [
    aws_iam_role_policy_attachment.workshop-tf-eks_cluster_ng-AmazonEKSWorkerNodePolicy,
    aws_iam_role_policy_attachment.workshop-tf-eks_cluster_ng-AmazonEKS_CNI_Policy,
    aws_iam_role_policy_attachment.workshop-tf-eks_cluster_ng-AmazonEC2ContainerRegistryReadOnly,
  ]
}
