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
  description = "DocumentDB engine"
  type        = string
  default     = "docdb"
}

variable "engine_version" {
  description = "DocumentDB engine version"
  type        = string
  default     = "8.0.1"
}

variable "port" {
  description = "DocumentDB port"
  type        = number
  default     = 27017
}

variable "instance_class" {
  description = "DocumentDB instance class"
  type        = string
  default     = "db.r6g.2xlarge"
}

variable "instance_count" {
  description = "Number of instances (1 primary + N-1 replicas)"
  type        = number
  default     = 3
}

variable "storage_type" {
  description = "Cluster storage type (standard or iopt1)"
  type        = string
  default     = "standard"
}

variable "master_username" {
  description = "Master username for self-managed authentication"
  type        = string
  default     = "developer"
}

variable "storage_encrypted" {
  description = "Enable encryption at rest"
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Number of days to retain automated backups (DocumentDB minimum is 1)"
  type        = number
  default     = 1
}

variable "deletion_protection" {
  description = "Enable deletion protection"
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot when destroying the cluster"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Optional tags"
  type        = map(string)
  default     = {}
}
