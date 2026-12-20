data "cloudflare_zone" "main" {
  filter = { name = local.domain }
}

resource "cloudflare_dns_record" "www" {
  zone_id = data.cloudflare_zone.main.id
  name    = "www.${local.domain}"
  type    = "CNAME"
  content = azurerm_static_web_app.webapp.default_host_name
  ttl     = 1
  proxied = false
}

resource "azurerm_static_web_app_custom_domain" "www" {
  static_web_app_id = azurerm_static_web_app.webapp.id
  domain_name       = "www.${local.domain}"
  validation_type   = "cname-delegation"
  depends_on        = [cloudflare_dns_record.www]
}

# Apex: Azure hands out a token, the TXT record proves ownership
resource "azurerm_static_web_app_custom_domain" "apex" {
  static_web_app_id = azurerm_static_web_app.webapp.id
  domain_name       = local.domain
  validation_type   = "dns-txt-token"
}

resource "cloudflare_dns_record" "apex_txt" {
  zone_id = data.cloudflare_zone.main.id
  name    = local.domain
  type    = "TXT"
  content = azurerm_static_web_app_custom_domain.apex.validation_token
  ttl     = 1
}

# Cloudflare flattens a CNAME on the apex, so this works without an IP
resource "cloudflare_dns_record" "apex" {
  zone_id = data.cloudflare_zone.main.id
  name    = local.domain
  type    = "CNAME"
  content = azurerm_static_web_app.webapp.default_host_name
  ttl     = 1
  proxied = false
}