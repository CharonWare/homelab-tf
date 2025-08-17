resource "local_file" "kube_config" {
  content  = k3s_server.main.kubeconfig
  filename = "${path.module}/kubeconfig.yaml"
}