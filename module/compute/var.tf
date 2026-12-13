variable "compute" {
    description = "The Compute configurations"
    type = map(object({
        name         = string
        machine_type = string
        zone         = string
        image        = string
        network_key  = string
        subnet_key   = string
    }))
  
}
