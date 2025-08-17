resource "k3s_server" "main" {
  auth = {
    host        = var.server_host
    user        = var.user
    private_key = file(var.private_key)
  }
  config = var.config
}