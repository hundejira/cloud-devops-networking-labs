output "vm1_internal_ip" {
  value = google_compute_instance.tf_mod2_lab1_vm1.network_interface[0].network_ip
}

output "vm1_external_ip" {
  value = google_compute_instance.tf_mod2_lab1_vm1.network_interface[0].access_config[0].nat_ip
}

output "vm2_internal_ip" {
  value = google_compute_instance.tf_mod2_lab1_vm2.network_interface[0].network_ip
}

output "vm2_external_ip" {
  value = google_compute_instance.tf_mod2_lab1_vm2.network_interface[0].access_config[0].nat_ip
}

output "vm3_internal_ip" {
  value = google_compute_instance.tf_mod2_lab1_vm3.network_interface[0].network_ip
}

output "vm4_internal_ip" {
  value = google_compute_instance.tf_mod2_lab1_vm4.network_interface[0].network_ip
}
