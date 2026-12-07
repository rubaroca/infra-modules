terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = ">= 5.16"
    }
  }
}

# El token llega por la variable de entorno CLOUDFLARE_API_TOKEN.
provider "cloudflare" {}

module "zone" {
  source = "../../"

  name       = "example.com"
  account_id = "0123456789abcdef0123456789abcdef"
}
