
resource "helm_release" "postgresql" {
  name       = "n8n-postgresql"
  repository = "oci://registry-1.docker.io/bitnamicharts"
  chart      = "postgresql"
  version    = "16.7.27"

  namespace        = "default"
  create_namespace = true

  wait    = true
  atomic  = true
  timeout = 600

  values = [
    yamlencode({
      architecture = "standalone"

      global = {
        security = {
          allowInsecureImages = true
        }
      }

      image = {
        registry   = "docker.io"
        repository = "bitnamilegacy/postgresql"
        tag        = "17.6.0-debian-12-r4"
      }

      auth = {
        username = "postgres"
        password = var.postgres_password
        database = "n8n"
      }

      primary = {
        persistence = {
          enabled      = true
          storageClass = "standard"
          size         = "10Gi"
        }
      }
    })
  ]
}
