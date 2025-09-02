variable "project_name" {
  type = string
}
variable "is_localstack" {
  type    = bool
  default = false
}

variable "kubernetes_version" {
  type = string
}

##VARIÁVEIS DE CAPACITY

variable "aut_scale_options" {
  type = object({
    min     = number
    max     = number
    desired = number
  })
}

variable "nodes_instance_sizes" {
  type = list(string)
}

# variable "region" {
#   type = string
# }
#
# variable "ssm_vpc" {
#   type = string
# }
# variable "ssm_public_subnets" {
#   type = list(string)
# }
# variable "ssm_private_subnets" {
#   type = list(string)
# }
# variable "ssm_pods_subnets" {
#   type = list(string)
# }