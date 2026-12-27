output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "arn" {
  description = "ARN of the service-linked role, or null when disabled."
  value       = try(aws_iam_service_linked_role.this[0].arn, null)
}

output "name" {
  description = "Name AWS assigned to the service-linked role, or null when disabled."
  value       = try(aws_iam_service_linked_role.this[0].name, null)
}

output "service_name" {
  description = "Service principal the role is linked to, or null when disabled."
  value       = try(aws_iam_service_linked_role.this[0].aws_service_name, null)
}
