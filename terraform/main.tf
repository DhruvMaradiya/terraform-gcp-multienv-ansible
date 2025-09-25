module "dev" {
  source         = "./infra"
  env            = "dev"
  project_id     = var.project_id
  region         = var.region
  zone           = var.zone
  public_key_path = "/home/dhruv/Documents/Devops/terraform/terraform+ansible/terraform-gcp-multienv-ansible/terraform/devops-key.pub"
}

module "stg" {
  source         = "./infra"
  env            = "stg"
  project_id     = var.project_id
  region         = var.region
  zone           = var.zone
  public_key_path = "/home/dhruv/Documents/Devops/terraform/terraform+ansible/terraform-gcp-multienv-ansible/terraform/devops-key.pub"
}

module "prd" {
  source         = "./infra"
  env            = "prd"
  project_id     = var.project_id
  region         = var.region
  zone           = var.zone
  public_key_path = "/home/dhruv/Documents/Devops/terraform/terraform+ansible/terraform-gcp-multienv-ansible/terraform/devops-key.pub"
}