output "dns_resolver_endpoint_name" {
  value = try(oci_dns_resolver_endpoint.this[0].name, null)
}

output "dns_resolver_id" {
  value = data.oci_core_vcn_dns_resolver_association.this.dns_resolver_id
}
