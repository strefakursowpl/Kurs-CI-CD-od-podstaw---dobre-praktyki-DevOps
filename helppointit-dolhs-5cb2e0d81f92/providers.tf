terraform {
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
}

variable "do_token" {
  description = "The API Token from your Digital Ocean Account"
  type        = string
  sensitive   = true
}

provider "digitalocean" {
  token = var.do_token
}