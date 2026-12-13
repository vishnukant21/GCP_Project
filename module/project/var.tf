variable "project" {
    type        = map(object({
        name            = string
        project_id      = string
        org_id          = string
        billing_account = string
    }))
  
}