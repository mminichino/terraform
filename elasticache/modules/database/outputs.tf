#

output "replication_group_id" {
  description = "ElastiCache replication group ID"
  value       = aws_elasticache_replication_group.database.id
}

output "replication_group_arn" {
  description = "ElastiCache replication group ARN"
  value       = aws_elasticache_replication_group.database.arn
}

output "primary_endpoint_address" {
  description = "Primary endpoint address (cluster mode disabled)"
  value       = try(aws_elasticache_replication_group.database.primary_endpoint_address, null)
}

output "reader_endpoint_address" {
  description = "Reader endpoint address (cluster mode disabled)"
  value       = try(aws_elasticache_replication_group.database.reader_endpoint_address, null)
}

output "configuration_endpoint_address" {
  description = "Configuration endpoint address (cluster mode enabled)"
  value       = try(aws_elasticache_replication_group.database.configuration_endpoint_address, null)
}

output "port" {
  description = "Cache port"
  value       = aws_elasticache_replication_group.database.port
}

output "member_clusters" {
  description = "Identifiers of all cache clusters in the replication group"
  value       = aws_elasticache_replication_group.database.member_clusters
}

output "security_group_id" {
  description = "Security group ID attached to the database"
  value       = aws_security_group.database_sg.id
}

output "engine_version_actual" {
  description = "Actual engine version in use"
  value       = aws_elasticache_replication_group.database.engine_version_actual
}

output "default_user_password" {
  value     = random_password.default.result
  sensitive = true
}
