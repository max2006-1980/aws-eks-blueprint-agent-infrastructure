
resource "kubernetes_ingress_v1" "ingress_route_vault" {
  metadata {
    name      = "ingress-route-vault"
    namespace = "vault"

    annotations = {
      "konghq.com/strip-path" = "false"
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

