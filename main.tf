# -----------------------------------------------------
# Atom: IAM Service-Linked Role
# Creates the default service-linked role for one AWS service.
# AWS defines the role's name, trust policy, and permissions.
# -----------------------------------------------------
resource "aws_iam_service_linked_role" "this" {
  count = local.enabled ? 1 : 0

  aws_service_name = var.service_name

  tags = local.tags
}
