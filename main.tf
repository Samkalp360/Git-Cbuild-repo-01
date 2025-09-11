provider "google" {
  credentials = file("samkalp-60720754460f.json")
  project     = var.project_id
  region      = var.region
  zone        = var.zone
}

variable "project_id" { default = "samkalp" }
variable "region" { default = "us-central1" }
variable "zone" { default = "us-central1-a" }
variable "vm_name" { default = "my-vm" }

resource "google_compute_instance" "default" {
  name         = var.vm_name
  machine_type = "e2-medium"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }
}
