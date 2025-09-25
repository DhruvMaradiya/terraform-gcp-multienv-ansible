#!/usr/bin/env bash
# run from repo-root/ansible
cd ../terraform
for env in dev stg prd; do
  IP=$(terraform output -raw ${env}_public_ip)
  cat > ../ansible/inventories/${env} <<EOF
[servers]
${env} ansible_host=${IP}

[servers:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/.ssh/devops-key
ansible_python_interpreter=/usr/bin/python3
EOF
done