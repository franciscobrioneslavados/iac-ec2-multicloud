resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

resource "tls_private_key" "this" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "this" {
  key_name   = "${random_string.suffix.result}-${var.global_tags["Environment"]}-${var.global_tags["ProjectName"]}-keypair"
  public_key = tls_private_key.this.public_key_openssh

  tags = merge(var.global_tags, {
    Name = "${var.global_tags["Environment"]}-${var.global_tags["ProjectName"]}-keypair"
  })
}

resource "local_file" "this" {
  content              = tls_private_key.this.private_key_pem
  filename             = "${path.root}/${aws_key_pair.this.key_name}.pem"
  file_permission      = "0400"
  directory_permission = "0700"
}


resource "aws_instance" "this" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.aws_subnet_id
  vpc_security_group_ids      = var.security_group_ids
  associate_public_ip_address = true
  user_data_replace_on_change = var.global_tags["Environment"] == "development" ? true : false # Reemplazar instance si  user_data  cambia
  user_data_base64            = var.user_data_script

  root_block_device {
    volume_type           = "gp3"
    delete_on_termination = true
    volume_size           = 20
  }

  key_name = aws_key_pair.this.key_name

  tags = merge(var.global_tags, {
    Name = "ec2-${var.global_tags["Environment"]}-${var.global_tags["ProjectName"]}-${random_string.suffix.result}-instance"
  })

  depends_on = [aws_key_pair.this]
}
