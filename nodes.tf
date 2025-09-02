resource "aws_eks_node_group" "main" {
  cluster_name  = aws_eks_cluster.main.name
  node_role_arn = aws_eks_cluster.main.arn
  #subnet_ids = data.aws_ssm_parameter.pod_subnets[*].value
  subnet_ids     = ""
  instance_types = var.nodes_instance_sizes
  scaling_config {
    desired_size = lookup(var.aut_scale_options, "desired")
    max_size     = lookup(var.aut_scale_options, "max")
    min_size     = lookup(var.aut_scale_options, "min")
  }


  labels = {
    "ingress/ready" = "true"
  }
  depends_on = [
    kubernetes_config_map.aws-auth
  ]
  timeouts {
    create = "1h"
    update = "2h"
    delete = "2h"
  }

  lifecycle {
    ignore_changes = [
      scaling_config[0].desired_size
    ]
  }
}