output "public_id_dev" {
  description = "public ip for ec2 dev"
  value       = module.server_dev.public_ip
}
