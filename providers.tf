terraform {
  required_providers {
    k3s = {
      source = "Striveworks/k3s"
    }
  }
}

provider "k3s" {
  k3s_version = "v1.33.3+k3s1"
}