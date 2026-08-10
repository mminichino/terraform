# Deploy ElastiCache database

locals {
  parameter_group_name = var.cluster_mode_enabled ? "default.valkey9.cluster.on" : "default.valkey9"
  # Multi-AZ and any replica topology require automatic failover
  automatic_failover_enabled = var.multi_az_enabled || (var.cluster_mode_enabled ? var.replicas_per_node_group > 0 : false)
}

resource "random_password" "default" {
  length      = 16
  special     = false
  upper       = true
  lower       = true
  numeric     = true
  min_upper   = 1
  min_lower   = 1
  min_numeric = 1
}

resource "aws_security_group" "database_sg" {
  name        = "${var.name}-database-sg"
  description = "ElastiCache database inbound traffic"
  vpc_id      = var.aws_vpc_id

  ingress {
    description = "Cache access from VPC (includes client nodes)"
    from_port   = var.port
    to_port     = var.port
    protocol    = "tcp"
    cidr_blocks = [var.aws_vpc_cidr]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.name}-database-sg"
  })
}

resource "aws_elasticache_subnet_group" "database" {
  name       = "${var.name}-database-subnet-group"
  subnet_ids = var.aws_subnet_id_list

  tags = merge(var.tags, {
    Name = "${var.name}-database-subnet-group"
  })
}

resource "aws_elasticache_user" "default" {
  user_id       = "${var.name}-default"
  user_name     = "default"
  engine        = var.engine
  access_string = "on ~* +@all"
  passwords     = [random_password.default.result]
}

resource "aws_elasticache_user_group" "database" {
  engine        = var.engine
  user_group_id = "${var.name}-users"
  user_ids      = [aws_elasticache_user.default.user_id]
}

resource "aws_elasticache_replication_group" "database" {
  replication_group_id = "${var.name}-database"
  description          = "ElastiCache ${var.engine} cluster for ${var.name}"

  engine               = var.engine
  engine_version       = var.engine_version
  node_type            = var.node_type
  port                 = var.port
  parameter_group_name = local.parameter_group_name

  subnet_group_name  = aws_elasticache_subnet_group.database.name
  security_group_ids = [aws_security_group.database_sg.id]

  cluster_mode = var.cluster_mode_enabled ? "enabled" : "disabled"

  num_node_groups         = var.cluster_mode_enabled ? var.num_node_groups : null
  replicas_per_node_group = var.cluster_mode_enabled ? var.replicas_per_node_group : null

  automatic_failover_enabled = local.automatic_failover_enabled
  multi_az_enabled           = var.multi_az_enabled

  at_rest_encryption_enabled = var.at_rest_encryption_enabled
  transit_encryption_enabled = var.transit_encryption_enabled
  snapshot_retention_limit   = var.snapshot_retention_limit

  user_group_ids             = [aws_elasticache_user_group.database.id]

  tags = merge(var.tags, {
    Name = "${var.name}-database"
  })
}
