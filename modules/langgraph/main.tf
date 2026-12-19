
resource "helm_release" "langgraph" {
  name       = "langgraph"
  repository = "https://langchain-ai.github.io/helm/"
  chart      = "langgraph-cloud"
  namespace  = "langgraph"
  create_namespace = true

  set = [
    {
      name  = "server.resources"
      value = "{}"
    }
  ]

  wait          = true
  wait_for_jobs = true
  timeout       = 1200

  atomic          = true
  cleanup_on_fail = true

  description = "LangGraph Agent Server deployment"
}
