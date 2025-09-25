resource "google_compute_instance" "server" {
  name         = "${var.env}-server"
  machine_type = var.machine_type
  zone         = var.zone
  project      = var.project_id

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
      size  = 20
    }
  }

  network_interface {
    network = "default"
    access_config {}   # ephemeral external IP
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(var.public_key_path)}"
  }

  labels = { env = var.env }
}

resource "google_storage_bucket" "bucket" {
  name     = "${var.env}-bucket-${random_id.suffix.hex}"
  location = var.region
  project  = var.project_id
  uniform_bucket_level_access = true
}

resource "random_id" "suffix" { byte_length = 4 }


resource "google_compute_firewall" "allow_ssh_http" {
  name    = "${var.env}-allow-ssh-http"
  network = "default"
  project = var.project_id   # <-- add this


  allow {
    protocol = "tcp"
    ports    = ["22", "80"]
  }

  source_ranges = ["0.0.0.0/0"]   # or [""] for your IP only
  target_tags   = [var.env]      # matches the label on the instance
}