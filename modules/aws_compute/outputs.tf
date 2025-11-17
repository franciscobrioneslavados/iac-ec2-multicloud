output "instance_public_ip" {
  value = aws_instance.this.public_ip
}

output "instance_public_dns" {
  value = aws_instance.this.public_dns
}

output "key_pair_name" {
  value = aws_key_pair.this.key_name
}