resource "google_compute_network" "custom_vpc" {
    for_each = var.vpc
    name = each.value.name
    auto_create_subnetworks = each.value.auto_create_subnetworks
    routing_mode = each.value.routing_mode
}

resource "google_compute_subnetwork" "custom_subnet" {
    for_each = var.subnet
    name          = each.value.name
    ip_cidr_range = each.value.ip_cidr_range
    region        = each.value.region
    network       = google_compute_network.custom_vpc[each.value.vpc_key].name
    private_ip_google_access = each.value.private_ip_google_access
}  