resource "k3s_agent" "main" {
  count = length(var.agent_hosts)

  auth = {
    host        = var.agent_hosts[count.index]
    user        = var.user
    private_key = file(var.private_key)
  }
  kubeconfig = k3s_server.main.kubeconfig
  server     = k3s_server.main.server
  token      = k3s_server.main.token
  config     = null
}