output "bastion_eip" {
  value = aws_eip.bastion_eip.public_ip
}

output "bastion_instance_id" {
  value = aws_instance.ifx_bastion_host.id
}

output "bastion_sg_id" {
  value = aws_security_group.ifx_bastion_host_sg.id
}

output "bastion_public_ip" {
  value       = aws_instance.ifx_bastion_host.public_ip   
  description = "Public IP of the bastion host"
}