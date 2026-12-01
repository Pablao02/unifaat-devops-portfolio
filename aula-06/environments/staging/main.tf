data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

module "vpc" {
  source       = "../../modules/vpc"
  project_name = var.project_name
  environment  = var.environment
  vpc_cidr     = var.vpc_cidr

  subnets = {
    public_1 = {
      cidr_block        = "10.20.1.0/24"
      availability_zone = data.aws_availability_zones.available.names[0]
      public            = true
    }
    private_1 = {
      cidr_block        = "10.20.2.0/24"
      availability_zone = data.aws_availability_zones.available.names[0]
      public            = false
    }
    private_2 = {
      cidr_block        = "10.20.3.0/24"
      availability_zone = data.aws_availability_zones.available.names[1]
      public            = false
    }
  }
}

module "ec2_security_group" {
  source       = "../../modules/security-group"
  name         = "${var.project_name}-${var.environment}-ec2-sg"
  description  = "Acesso da aplicao EC2"
  vpc_id       = module.vpc.vpc_id
  project_name = var.project_name
  environment  = var.environment

  ingress_rules = [
    {
      description = "SSH restrito"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = [var.ssh_cidr]
    },
    {
      description = "API"
      from_port   = 3000
      to_port     = 3000
      protocol    = "tcp"
      cidr_blocks = [var.ssh_cidr]
    }
  ]

  egress_rules = [
    {
      description = "Saida para Internet"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

module "rds_security_group" {
  source       = "../../modules/security-group"
  name         = "${var.project_name}-${var.environment}-rds-sg"
  description  = "Acesso PostgreSQL somente pela EC2"
  vpc_id       = module.vpc.vpc_id
  project_name = var.project_name
  environment  = var.environment

  ingress_rules = [
    {
      description     = "PostgreSQL da EC2"
      from_port       = 5432
      to_port         = 5432
      protocol        = "tcp"
      security_groups = [module.ec2_security_group.security_group_id]
    }
  ]

  egress_rules = [
    {
      description = "Saida"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

module "ec2" {
  source              = "../../modules/ec2"
  project_name        = var.project_name
  environment         = var.environment
  ami_id              = data.aws_ami.amazon_linux.id
  instance_type       = var.instance_type
  subnet_id           = module.vpc.subnet_ids["public_1"]
  security_group_ids  = [module.ec2_security_group.security_group_id]
  key_name            = var.key_name
  associate_public_ip = true
}

module "rds" {
  source                 = "../../modules/rds"
  project_name           = var.project_name
  environment            = var.environment
  environment_identifier = "database"
  db_name                = var.db_name
  db_username            = var.db_username
  db_password            = var.db_password
  subnet_ids = [
    module.vpc.subnet_ids["private_1"],
    module.vpc.subnet_ids["private_2"]
  ]
  security_group_ids        = [module.rds_security_group.security_group_id]
  instance_class            = var.db_instance_class
  deletion_protection       = true
  skip_final_snapshot       = false
  final_snapshot_identifier = "technova-staging-final"
  multi_az                  = true
}
