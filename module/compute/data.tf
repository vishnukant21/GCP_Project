data "google_compute_subnetwork" "custom_subnet" {
  for_each = var.compute
  name     = each.value.name
  region   = each.value.region
  
}