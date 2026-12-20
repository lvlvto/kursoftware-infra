variable "sku" {
  description = "Static Web App plan: Free or Standard."
  type        = string
  default     = "Free"

  validation {
    condition     = contains(["Free", "Standard"], var.sku)
    error_message = "SKU has to be: Free/Standard."
  }
}
locals {
  rg_name      = "rg-kursoftware-web-prod-weu"
  webapp_name  = "stapp-kursoftware-web-prod"
  localization = "westeurope"
  domain       = "kursoftware.com"
}