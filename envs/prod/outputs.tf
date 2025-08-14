output "web_vm_public_ip" { value = module.web_vm.public_ip }
output "db_fqdn" { value = module.db.fqdn }
output "db_connection_string" { value = module.db.connection_string }