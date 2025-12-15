terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "4.51.0"
    }
  }
}

########################
# 1) VPC NETWORKS
########################

resource "google_compute_network" "tf_mod2_lab1_vpc1" {
  name                    = "tf-mod2-lab1-vpc1"
  auto_create_subnetworks = false
}

resource "google_compute_network" "tf_mod2_lab1_vpc2" {
  name                    = "tf-mod2-lab1-vpc2"
  auto_create_subnetworks = false
}

########################
# 2) SUBNETWORKS
########################

resource "google_compute_subnetwork" "tf_mod2_lab1_sub1" {
  name          = "tf-mod2-lab1-sub1"
  ip_cidr_range = "10.10.1.0/24"
  region        = var.region
  network       = google_compute_network.tf_mod2_lab1_vpc1.self_link
}

resource "google_compute_subnetwork" "tf_mod2_lab1_sub2" {
  name          = "tf-mod2-lab1-sub2"
  ip_cidr_range = "10.20.2.0/24"
  region        = var.region
  network       = google_compute_network.tf_mod2_lab1_vpc2.self_link
}

resource "google_compute_subnetwork" "tf_mod2_lab1_sub3" {
  name          = "tf-mod2-lab1-sub3"
  ip_cidr_range = "10.20.3.0/24"
  region        = var.region
  network       = google_compute_network.tf_mod2_lab1_vpc2.self_link
}

########################
# 3) FIREWALL RULES
########################
# Required by the PDF:
# - allow ICMP
# - allow TCP 22 and 1234
# - from 0.0.0.0/0

resource "google_compute_firewall" "tf_mod2_lab1_fwrule1" {
  name    = "tf-mod2-lab1-fwrule1"
  network = google_compute_network.tf_mod2_lab1_vpc1.self_link

  direction = "INGRESS"

  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
    ports    = ["22", "1234"]
  }

  source_ranges = ["0.0.0.0/0"]
}

resource "google_compute_firewall" "tf_mod2_lab1_fwrule2" {
  name    = "tf-mod2-lab1-fwrule2"
  network = google_compute_network.tf_mod2_lab1_vpc2.self_link

  direction = "INGRESS"

  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
    ports    = ["22", "1234"]
  }

  source_ranges = ["0.0.0.0/0"]
}

########################
# 4) VMs
########################
# Lab expects:
# - vm1 in sub1 (vpc1)
# - vm2 and vm3 in sub2 (vpc2)
# - vm4 in sub3 (vpc2)
# vm1 & vm2 should install netcat-traditional + ncat via startup-script

resource "google_compute_instance" "tf_mod2_lab1_vm1" {
  name         = "tf-mod2-lab1-vm1"
  machine_type = var.machine_type
  zone         = var.zone

  network_interface {
    subnetwork = google_compute_subnetwork.tf_mod2_lab1_sub1.self_link

    # External IP (so you can SSH from your PC and for external tests)
    access_config {
      network_tier = "STANDARD"
    }
  }

  boot_disk {
    initialize_params {
      image = var.image
      size  = 30
      type  = "pd-standard"
    }
  }

  metadata = {
    startup-script = "sudo apt update; sudo apt install -y netcat-traditional ncat;"
  }
}

resource "google_compute_instance" "tf_mod2_lab1_vm2" {
  name         = "tf-mod2-lab1-vm2"
  machine_type = var.machine_type
  zone         = var.zone

  network_interface {
    subnetwork = google_compute_subnetwork.tf_mod2_lab1_sub2.self_link

    # External IP (vm1 tests vm2 via external IP per PDF)
    access_config {
      network_tier = "STANDARD"
    }
  }

  boot_disk {
    initialize_params {
      image = var.image
      size  = 30
      type  = "pd-standard"
    }
  }

  metadata = {
    startup-script = "sudo apt update; sudo apt install -y netcat-traditional ncat;"
  }
}

# vm3: internal only
resource "google_compute_instance" "tf_mod2_lab1_vm3" {
  name         = "tf-mod2-lab1-vm3"
  machine_type = var.machine_type
  zone         = var.zone

  network_interface {
    subnetwork = google_compute_subnetwork.tf_mod2_lab1_sub2.self_link
    # no access_config => no external IP
  }

  boot_disk {
    initialize_params {
      image = var.image
      size  = 30
      type  = "pd-standard"
    }
  }
}

# vm4: internal only
resource "google_compute_instance" "tf_mod2_lab1_vm4" {
  name         = "tf-mod2-lab1-vm4"
  machine_type = var.machine_type
  zone         = var.zone

  network_interface {
    subnetwork = google_compute_subnetwork.tf_mod2_lab1_sub3.self_link
    # no access_config => no external IP
  }

  boot_disk {
    initialize_params {
      image = var.image
      size  = 30
      type  = "pd-standard"
    }
  }
}
