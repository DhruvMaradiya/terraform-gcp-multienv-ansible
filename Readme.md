## Multi-Env GCP + Apache + Ansible

_(Terraform provisions, Ansible configures)_

## What we built

*   Three isolated environments (dev / stage / prod) on Google Cloud
*   Each: 1 VM (Ubuntu 22.04) + 1 Cloud-Storage bucket + firewall rule
*   Apache httpd installed and serving a per-environment web page on port 80
*   One-command reproducible teardown/restore

## Folder map

```plaintext
├── ansible
│   ├── inventories
│   │   ├── dev
│   │   ├── prd
│   │   └── stg
│   ├── playbooks
│   │   ├── install_apache.yml
│   │   └── roles
│   │       └── apache-role
│   │           ├── files
│   │           │   └── index.html
│   │           ├── handlers
│   │           │   └── main.yml
│   │           ├── tasks
│   │           │   └── main.yml
│   │           └── templates
│   │               └── index.html.j2
│   └── update_inventories.sh
├── Readme
└── terraform
    ├── devops-key.pub
    ├── infra
    │   ├── main.tf
    │   ├── outputs.tf
    │   └── variables.tf
    ├── main.tf
    ├── outputs.tf
    ├── providers.tf
    ├── terraform.tf
    └── variables.tf

12 directories, 19 files
```

## Quick start

```plaintext
# 0.  prerequisites
gcloud auth application-default login
terraform --version        # &gt;= 1.3
ansible  --version        # &gt;= 2.12

# 1.  create remote state bucket (once)
gsutil mb -p YOUR_PROJECT -l us-central1 gs://YOUR_UNIQUE_TF_BUCKET

# 2.  spin up infra
cd terraform
terraform init -backend-config="bucket=YOUR_UNIQUE_TF_BUCKET"
terraform apply -var="project_id=YOUR_PROJECT" -auto-approve
#   → outputs dev_public_ip / stg_public_ip / prd_public_ip

# 3.  build Ansible inventory
cd ../ansible
chmod +x update_inventories.sh
./update_inventories.sh      # creates inventories/{dev,stg,prd}

# 4.  install Apache on every env
ansible-playbook -i inventories/dev  playbooks/install_apache.yml
ansible-playbook -i inventories/stg  playbooks/install_apache.yml
ansible-playbook -i inventories/prd  playbooks/install_apache.yml

# 5.  enjoy
curl http://$(terraform -chdir=../terraform output -raw dev_public_ip)
#   → “Hello from dev environment (Apache httpd)”
```

## Tear-down

```plaintext
cd terraform
terraform destroy -auto-approve
gsutil rm -r gs://YOUR_UNIQUE_TF_BUCKET   # optional
```

## What worked ✅

*   Modular Terraform for multi-env
*   GCS back-end with state locking
*   Dynamic inventory from Terraform outputs
*   Ansible role installs Apache + template per env
*   Firewall rule opens 22 + 80 (tag-based)
*   Full idempotent rebuild in \< 5 min

## Stack used

Google Cloud Compute Engine, Cloud Storage, Terraform, Ansible, Apache, Ubuntu 22.04