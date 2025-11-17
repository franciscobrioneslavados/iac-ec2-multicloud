locals {
  global_tags = {
    "Environment" = var.environment
    "ManagedBy"   = var.managed_by
    "OwnerName"   = var.owner_name
    "ProjectName" = var.project_name
  }
}

module "azure_rg_mcloud" {
  source = "../../modules/azure_resources_group"

  location    = var.azure_location
  suffix_name = "multicloud"
  global_tags = local.global_tags
}

module "azure_network" {
  source = "../../modules/azure_network"

  suffix_name         = "multicloud"
  resource_group_name = module.azure_rg_mcloud.resource_group_name
  location            = var.azure_location
  ssh_allowed_cidr    = var.ssh_allowed_cidr
  global_tags         = local.global_tags
}

data "cloudinit_config" "azure" {
  gzip          = true
  base64_encode = true

  part {
    filename     = "cloud-config.yaml"
    content_type = "text/cloud-config"
    content      = file("../../scripts/azure-front.yaml")
  }
}

module "azure_compute_frontend" {
  source = "../../modules/azure_compute"

  suffix_name           = "frontend-mcloud"
  resource_group_name   = module.azure_rg_mcloud.resource_group_name
  resource_group_id     = module.azure_rg_mcloud.resource_group_id
  network_interface_ids = [module.azure_network.network_interface_id]
  location              = var.azure_location
  size                  = "Standard_B1s"
  custom_data           = data.cloudinit_config.azure.rendered
  global_tags           = local.global_tags
}



resource "aws_security_group" "front_sg" {
  name   = "front-sg"
  vpc_id = var.aws_vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.ssh_allowed_cidr
  }

  # ICMP (ping)
  ingress {
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = var.ssh_allowed_cidr
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "lb_sg" {
  name   = "lb-sg"
  vpc_id = var.aws_vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.ssh_allowed_cidr
  }

  # ICMP (ping)
  ingress {
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = var.ssh_allowed_cidr
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

data "cloudinit_config" "aws-front" {
  gzip          = false
  base64_encode = true

  part {
    filename     = "init.yaml"
    content_type = "text/cloud-config"
    content      = file("../../scripts/aws-front.yaml")
  }
}

module "aws_compute_frontend" {
  source = "../../modules/aws_compute"

  # ami_id             = "ami-0cae6d6fe6048ca2c" # Linux Amazon 2 AMI (HVM), SSD Volume Type
  ami_id             = "ami-0ecb62995f68bb549" # Ubuntu Server 22.04 LTS (HVM), SSD Volume Type
  instance_type      = var.aws_instance_type
  aws_subnet_id      = var.aws_public_subnet_ids[0]
  security_group_ids = [aws_security_group.front_sg.id]
  user_data_script   = data.cloudinit_config.aws-front.rendered
  global_tags        = local.global_tags
}

data "cloudinit_config" "haproxy" {
  gzip          = false
  base64_encode = true # AWS lo necesita, Azure NO

  part {
    filename     = "init.yaml"
    content_type = "text/cloud-config"
    content = templatefile("../../scripts/haproxy.yaml", {
      AWS_FRONTEND_IP   = module.aws_compute_frontend.instance_public_ip
      AZURE_FRONTEND_IP = module.azure_compute_frontend.vm_public_ip_address
    })
  }
}

module "aws_compute_haproxy" {
  source = "../../modules/aws_compute"

  ami_id             = "ami-0ecb62995f68bb549"
  instance_type      = var.aws_instance_type
  aws_subnet_id      = var.aws_public_subnet_ids[0]
  security_group_ids = [aws_security_group.front_sg.id]
  user_data_script   = data.cloudinit_config.haproxy.rendered
  global_tags        = local.global_tags
}
