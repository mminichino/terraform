#

output "cluster_id" {
  description = "DocumentDB cluster ID"
  value       = aws_docdb_cluster.database.id
}

output "cluster_arn" {
  description = "DocumentDB cluster ARN"
  value       = aws_docdb_cluster.database.arn
}

output "cluster_endpoint" {
  description = "DocumentDB cluster writer endpoint"
  value       = aws_docdb_cluster.database.endpoint
}

output "cluster_reader_endpoint" {
  description = "DocumentDB cluster reader endpoint"
  value       = aws_docdb_cluster.database.reader_endpoint
}

output "port" {
  description = "DocumentDB port"
  value       = aws_docdb_cluster.database.port
}

output "instance_identifiers" {
  description = "Identifiers of all DocumentDB cluster instances"
  value       = aws_docdb_cluster_instance.database[*].id
}

output "security_group_id" {
  description = "Security group ID attached to the database"
  value       = aws_security_group.database_sg.id
}

output "engine_version_actual" {
  description = "Actual engine version in use"
  value       = aws_docdb_cluster.database.engine_version
}

output "master_username" {
  description = "Master username"
  value       = aws_docdb_cluster.database.master_username
}

output "master_password" {
  description = "Master password"
  value       = random_password.default.result
  sensitive   = true
}
