

resource "helm_release" "vault" {
  name       = "vault"
  repository = "https://helm.releases.hashicorp.com"
  chart      = "vault"
  namespace  = "vault"

  create_namespace = true

  values = [
    yamlencode({
      server = {
        ha = {
          enabled  = true
          replicas = 3

          raft = {
            enabled = true
          }
        }
      }

      ui = {
        enabled = true
      }

      injector = {
        enabled = true
      }
    })
  ]

  timeout = 600
  wait    = true
}
