terraform {
  required_providers {
    null = {
      source = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

provider "null" {}

resource "null_resource" "kind_cluster" {
  provisioner "local-exec" {
    command = "kind create cluster --name terraform-cluster"
  }
}
