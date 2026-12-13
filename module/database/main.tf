resource "google_sql_database" "database" {
    for_each = var.database
  name     = each.value.name
  instance = each.value.instance
}

resource "google_sql_database_instance" "instance" {
    for_each = var.database_instance
  name             = each.value.name
  region           = each.value.region
  database_version = each.value.database_version
  settings {
    tier = each.value.tier
  }

  deletion_protection  = each.value.deletion_protection
}