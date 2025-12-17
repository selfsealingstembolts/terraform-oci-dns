variable "compartment_id" {
  type        = string
  description = "The OCID of the comparment to create resources in."
  default     = null
}

variable "vcn_id" {
  type        = string
  description = "The OCID of the VCN to use"
  default     = null
}

variable "dns_resolver_endpoint" {
  default = {}
  type = object({
    is_forwarding      = optional(bool)
    is_listening       = optional(bool)
    name               = optional(string)
    resolver_id        = optional(string)
    subnet_id          = optional(string)
    scope              = optional(string)
    endpoint_type      = optional(string)
    forwarding_address = optional(string)
    listening_address  = optional(string)
    nsg_ids            = optional(list(string))
  })
}

variable "dns_resolver" {
  default = {}
  type = object({
    compartment_id = optional(string)
    display_name   = optional(string)
    resolver_id    = optional(string)
    scope          = optional(string)
    attached_views = optional(object({
      view_id = optional(string)
    }))
    rules = optional(object({
      action                    = optional(string)
      destination_addresses     = optional(list(string))
      source_endpoint_name      = optional(string)
      client_address_conditions = optional(list(string))
      qname_cover_conditions    = optional(list(string))
    }))
    freeform_tags = optional(map(any), {})
    defined_tags  = optional(map(any), {})
  })
}
