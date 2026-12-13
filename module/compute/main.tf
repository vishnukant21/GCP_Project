resource "google_compute_instance" "compute" {
  for_each     = var.compute
  name         = each.value.name
  machine_type = each.value.machine_type
  zone         = each.value.zone

  boot_disk {
    initialize_params {
      image = each.value.image
    }
  }
  network_interface {
    network    = google_compute_network.custom_vpc[each.value.vpc_key].name
    subnetwork = data.google_compute_subnetwork.custom_subnet[each.value.subnet_key].self_link

  }
  metadata_startup_script = <<-EOF
    #!/bin/bash
    apyt-get update
    apt-get install -y apache2
    systemctl enable apache2
    systemctl start apache2
  EOF
}