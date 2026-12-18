

resource "helm_release" "litellm" {
  name             = "litellm"
  repository       = "oci://ghcr.io/berriai/litellm/chart"
  chart            = "litellm"
  namespace        = "litellm"
  version          = "1.0.0"

  create_namespace = true

  atomic           = true
  cleanup_on_fail  = true
  wait             = true
  timeout          = 1800

  values = [
    yamlencode({
      image = {
        tag = "lts"
      }

      gateway = {
        replicaCount = 2
      }

      backend = {
        replicaCount = 2
      }

      ui = {
        enabled = true
      }
    })
  ]
}
