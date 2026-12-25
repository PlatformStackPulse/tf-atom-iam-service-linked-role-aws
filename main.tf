variable "service_name" {
  description = "Exact service principal published by AWS for its default service-linked role."
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9-]+([.][a-z0-9-]+)*[.]amazonaws[.]com$", var.service_name))
    error_message = "Specify an AWS service name such as autoscaling.amazonaws.com."
  }
}

locals {
  enabled = module.this.enabled
  tags    = module.this.tags
}

resource "aws_iam_service_linked_role" "this" {
  count            = local.enabled ? 1 : 0
  aws_service_name = var.service_name
  tags             = local.tags
}

output "arn" {
  value = one(aws_iam_service_linked_role.this[*].arn)
}
