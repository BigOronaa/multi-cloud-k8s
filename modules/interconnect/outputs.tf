output "interconnect_status" {
  value = var.enabled ? "Interconnection enabled" : "Interconnection disabled (design only)"
}
