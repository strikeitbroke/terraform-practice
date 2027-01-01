output "public_id" {
  description = "public ip for ec2 PROD"
  value       = module.server.public_ip
}
