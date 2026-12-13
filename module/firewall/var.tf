variable "firewall" {
  type = map(object({
    name    = string
    network = string
  }))
}