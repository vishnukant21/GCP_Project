resource "google_project" "project" {
    for_each = var.project
  name            = each.value.name
  project_id      = each.value.project_id
  org_id          = each.value.org_id
  billing_account = each.value.billing_account
}

output "project_id" {
  value = google_project.project[each.key].project_id
}