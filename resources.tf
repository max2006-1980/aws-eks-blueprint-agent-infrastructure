
###  ---  Application  ---  ###
module "httpd" {
  source = "./modules/httpd"
  depends_on = [kubernetes_namespace.migration]

  name   = "httpd-server"
  image = "virtapp/apache:7f6c4bf4-3-6"
  service_port = 8080
  service_type = "ClusterIP"
}

module "kong" {
  source = "./modules/kong"
  depends_on = [module.httpd]
}

module "argo-events" {
  source = "./modules/argo-events"
  depends_on = [module.kong]
}

module "keda" {
  source = "./modules/keda"
  depends_on = [module.kong]
}

module "langgraph" {
  source = "./modules/langgraph"
  depends_on = [
    module.keda,
    module.argo-events
  ]
}

#module "ingress" {
#  source = "./modules/ingress"
#  depends_on = [module.vault]
#}



