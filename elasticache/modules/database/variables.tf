#

variable "name" {
  description = "Deployment name"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-2"
}

variable "aws_vpc_id" {
  description = "AWS VPC id"
  type        = string
}

variable "aws_vpc_cidr" {
  description = "VPC CIDR"
  type        = string
}

variable "aws_subnet_id_list" {
  description = "Subnet id list"
  type        = list(string)
}

variable "engine" {
  description = "Cache engine"
  type        = string
  default     = "valkey"
}

variable "engine_version" {
  description = "Cache engine version"
  type        = string
  default     = "9.1"
}

variable "port" {
  description = "Cache port"
  type        = number
  default     = 12000
}

variable "node_type" {
  description = "ElastiCache node type"
  type        = string
  default     = "cache.r6g.2xlarge"
}

variable "cluster_mode_enabled" {
  description = "Enable Redis/Valkey cluster mode (sharding)"
  type        = bool
  default     = true
}

variable "num_node_groups" {
  description = "Number of shards (node groups) when cluster mode is enabled"
  type        = number
  default     = 3
}

variable "replicas_per_node_group" {
  description = "Number of replicas per shard when cluster mode is enabled"
  type        = number
  default     = 1
}

variable "multi_az_enabled" {
  description = "Enable Multi-AZ"
  type        = bool
  default     = true
}

variable "at_rest_encryption_enabled" {
  description = "Enable encryption at rest"
  type        = bool
  default     = false
}

variable "transit_encryption_enabled" {
  description = "Enable encryption in transit"
  type        = bool
  default     = false
}

variable "snapshot_retention_limit" {
  description = "Number of days to retain automatic snapshots (0 disables backups)"
  type        = number
  default     = 0
}

variable "tags" {
  description = "Optional tags"
  type        = map(string)
  default     = {}
}
