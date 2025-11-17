output "ssh_connect_aws_instance" {
  description = "Comando SSH para conectar a la NAT Instance"
  value = {
    # aws_frontend = module.aws_compute_frontend.key_pair_name
    aws_frontend = "ssh -i ${module.aws_compute_frontend.key_pair_name}.pem ubuntu@${module.aws_compute_frontend.instance_public_dns}"
    # aws_haproxy  = module.aws_compute_haproxy.key_pair_name
    aws_haproxy = "ssh -i ${module.aws_compute_haproxy.key_pair_name}.pem ubuntu@${module.aws_compute_haproxy.instance_public_dns}"

  }
}

output "public_ip_aws_instance" {
  description = "Dirección IP pública de la instancia AWS"
  value = {
    aws_frontend = module.aws_compute_frontend.instance_public_ip
    aws_haproxy  = module.aws_compute_haproxy.instance_public_ip
  }
}

output "azure_vm_public_ip_address" {
  description = "Ruta del archivo PEM de Azure"
  value       = module.azure_compute_frontend.vm_public_ip_address
}

output "key_name" {
  description = "Ruta del archivo PEM de Azure"
  value       = module.azure_compute_frontend.local_pem_file
}

