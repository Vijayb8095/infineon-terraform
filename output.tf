output "vpc_id" {
  value = module.vpc.vpc_id
}

output "bastion_instance_id" {
  value = module.bastion-host.bastion_instance_id
}

output "bastion_public_ip" {
  value = module.bastion-host.bastion_public_ip
}
