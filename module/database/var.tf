variable "database" {
  type = map(object({
    name     = string
    instance = string
  }))
}

variable "database_instance" {
  type = map(object({
    name             = string
    region           = string
    database_version = string
    tier             = string
    deletion_protection = bool
  }))
}