output "ec2_public_dns" {
  value = module.frontend1.public_dns
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "security_group_id" {
  value = module.front_security_group.security_group_id
}

output "front-instance-id" {
  value = module.frontend1.instance_id
}

output "backend1-instance-id" {
  value = module.backend1.instance_id
}

output "backend2-instance-id" {
  value = module.backend2.instance_id
}