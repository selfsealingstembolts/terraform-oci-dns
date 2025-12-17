resource "oci_dns_resolver_endpoint" "this" {
  count         = var.dns_resolver_endpoint.name != null ? 1 : 0
  is_forwarding = var.dns_resolver_endpoint.is_forwarding
  is_listening  = var.dns_resolver_endpoint.is_listening
  name          = var.dns_resolver_endpoint.name
  resolver_id   = coalesce(var.dns_resolver_endpoint.resolver_id, data.oci_core_vcn_dns_resolver_association.this.dns_resolver_id)
  subnet_id     = var.dns_resolver_endpoint.subnet_id
  scope         = coalesce(var.dns_resolver_endpoint.scope, "PRIVATE")

  endpoint_type      = coalesce(var.dns_resolver_endpoint.endpoint_type, "VNIC")
  forwarding_address = var.dns_resolver_endpoint.forwarding_address
  listening_address  = var.dns_resolver_endpoint.listening_address
  nsg_ids            = var.dns_resolver_endpoint.nsg_ids
}

resource "oci_dns_resolver" "this" {
  count          = var.dns_resolver.rules != null ? 1 : 0
  compartment_id = var.compartment_id
  display_name   = var.dns_resolver.display_name
  resolver_id    = coalesce(var.dns_resolver.resolver_id, data.oci_core_vcn_dns_resolver_association.this.dns_resolver_id)
  scope          = coalesce(var.dns_resolver.scope, "PRIVATE")

  dynamic "attached_views" {
    for_each = var.dns_resolver.attached_views.view_id != null ? [1] : []
    content {
      view_id = var.dns_resolver.attached_views.view_id
    }
  }

  dynamic "rules" {
    for_each = var.dns_resolver.rules != null ? [1] : []
    content {
      action                = coalesce(var.dns_resolver.rules.action, "FORWARD")
      destination_addresses = var.dns_resolver.rules.destination_addresses
      source_endpoint_name  = var.dns_resolver.rules.source_endpoint_name

      client_address_conditions = var.dns_resolver.rules.client_address_conditions
      qname_cover_conditions    = var.dns_resolver.rules.qname_cover_conditions
    }
  }

  freeform_tags = var.dns_resolver.freeform_tags
  defined_tags  = var.dns_resolver.defined_tags

  lifecycle {
    ignore_changes = [
      display_name, freeform_tags, defined_tags
    ]
  }
}
