resource "google_compute_firewall" "firewall" {
    for_each = var.firewall
  name    = each.value.name
  network = each.value.network

  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
    ports    = ["80", "8080", "1000-2000"]
  }
}
