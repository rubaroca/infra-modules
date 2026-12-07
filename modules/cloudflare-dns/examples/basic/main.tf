terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = ">= 5.16"
    }
  }
}

provider "cloudflare" {}

module "dns" {
  source = "../../"

  zone_id = "0123456789abcdef0123456789abcdef"

  records = {
    web_apex = {
      name    = "@"
      type    = "CNAME"
      content = "usuario.github.io"
      proxied = true
    }
    dmarc = {
      name    = "_dmarc"
      type    = "TXT"
      content = "v=DMARC1; p=reject; adkim=s; aspf=s"
    }
  }
}
