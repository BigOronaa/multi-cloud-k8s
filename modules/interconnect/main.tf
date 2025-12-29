# =====================
# AWS SIDE (VPN Gateway)
# =====================
resource "aws_vpn_gateway" "this" {
  count  = var.enabled ? 1 : 0
  vpc_id = var.aws_vpc_id

  tags = {
    Name = "aws-gcp-vpn-gateway"
  }
}

resource "aws_customer_gateway" "gcp" {
  count       = var.enabled ? 1 : 0
  bgp_asn    = 65000
  ip_address = "35.1.1.1" # Placeholder GCP VPN IP (documented)
  type       = "ipsec.1"

  tags = {
    Name = "gcp-customer-gateway"
  }
}

resource "aws_vpn_connection" "aws_to_gcp" {
  count               = var.enabled ? 1 : 0
  vpn_gateway_id      = aws_vpn_gateway.this[0].id
  customer_gateway_id = aws_customer_gateway.gcp[0].id
  type                = "ipsec.1"

  static_routes_only = true
}

# =====================
# GCP SIDE (Cloud VPN)
# =====================
resource "google_compute_vpn_gateway" "this" {
  count   = var.enabled ? 1 : 0
  name    = "gcp-aws-vpn-gateway"
  network = var.gcp_network
}

resource "google_compute_vpn_tunnel" "gcp_to_aws" {
  count            = var.enabled ? 1 : 0
  name             = "gcp-to-aws-tunnel"
  peer_ip          = "18.1.1.1" # Placeholder AWS VPN IP
  shared_secret    = "example-shared-secret"
  target_vpn_gateway = google_compute_vpn_gateway.this[0].id
}
