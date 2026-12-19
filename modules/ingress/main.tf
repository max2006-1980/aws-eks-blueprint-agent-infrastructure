
resource "kubernetes_manifest" "vault_rate_limit" {
  manifest = {
    apiVersion = "configuration.konghq.com/v1"
    kind       = "KongPlugin"

    metadata = {
      name      = "vault-rate-limit"
      namespace = "vault"
    }

    plugin = "rate-limiting"

    config = {
      minute                 = 100
      policy                 = "local"
      limit_by               = "ip"
      fault_tolerant         = true
      hide_client_headers    = false
    }
  }
}


resource "kubernetes_ingress_v1" "ingress_route_vault" {
  metadata {
    name      = "ingress-route-vault"
    namespace = "vault"

    annotations = {
      "konghq.com/strip-path" = "false"
      "konghq.com/plugins"    = "vault-rate-limit"
    }
  }

  spec {
    ingress_class_name = "kong"

    tls {
      hosts       = ["vault.crypterio.co"]
      secret_name = "crt"
    }

    rule {
      host = "vault.crypterio.co"

      http {
        path {
          path      = "/"
          path_type = "Prefix"

          backend {
            service {
              name = "vault-ui"

              port {
                number = 8200
              }
            }
          }
        }
      }
    }
  }

  depends_on = [
    kubernetes_manifest.vault_rate_limit
  ]
}

