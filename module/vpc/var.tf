variable "vpc" {
  description = "The VPC configurations"
  type        = map(object({
    name                    = string
    auto_create_subnetworks = bool
    routing_mode            = string
  }))   
  
}

variable "subnet" {
  description = "The Subnet configurations"
  type        = map(object({
    name                    = string
    ip_cidr_range           = string
    region                  = string
    vpc_key                 = string
    private_ip_google_access = bool
  }))
}