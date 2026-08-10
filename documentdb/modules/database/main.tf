# Deploy DocumentDB database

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
  description = "DocumentDB database inbound traffic"
  vpc_id      = var.aws_vpc_id

  ingress {
    description = "DocumentDB access from VPC (includes client nodes)"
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

resource "aws_docdb_subnet_group" "database" {
  name       = "${var.name}-database-subnet-group"
  subnet_ids = var.aws_subnet_id_list

  tags = merge(var.tags, {
    Name = "${var.name}-database-subnet-group"
  })
}

resource "aws_docdb_cluster" "database" {
  cluster_identifier = "${var.name}-database"
  engine             = var.engine
  engine_version     = var.engine_version
  port               = var.port

  master_username = var.master_username
  master_password = random_password.default.result

  db_subnet_group_name   = aws_docdb_subnet_group.database.name
  vpc_security_group_ids = [aws_security_group.database_sg.id]

  storage_type      = var.storage_type
  storage_encrypted = var.storage_encrypted

  backup_retention_period = var.backup_retention_period
  deletion_protection     = var.deletion_protection
  skip_final_snapshot     = var.skip_final_snapshot

  tags = merge(var.tags, {
    Name = "${var.name}-database"
  })
}

resource "aws_docdb_cluster_instance" "database" {
  count              = var.instance_count
  identifier         = "${var.name}-database-${count.index + 1}"
  cluster_identifier = aws_docdb_cluster.database.id
  instance_class     = var.instance_class
  engine             = var.engine

  tags = merge(var.tags, {
    Name = "${var.name}-database-${count.index + 1}"
  })
}
