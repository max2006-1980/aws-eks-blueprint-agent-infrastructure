
resource "helm_release" "aembit_quickstart" {
  name       = "aembit-quickstart"
  repository = "https://helm.aembit.io"
  chart      = "quickstart"

  namespace        = "aembit-quickstart"
  create_namespace = true

  wait          = true
  wait_for_jobs = true
  timeout       = 600

  atomic          = true
  cleanup_on_fail = true

}
