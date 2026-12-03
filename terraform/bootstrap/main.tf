# Platform layer - owned by Terraform
resource "kubernetes_namespace_v1" "team" {
  metadata {
    name = var.team
    labels = {
      "managed-by" = "terraform"
    }
  }
}

resource "kubernetes_resource_quota_v1" "team" {
  metadata {
    name      = "${var.team}-quota"
    namespace = kubernetes_namespace_v1.team.metadata[0].name
  }
  spec {
    hard = {
      pods              = "10"
      "requests.cpu"    = "1"
      "requests.memory" = "1Gi"
    }
  }
}

# Hand-over point - Terraform creates the Argo CD Application, Argo CD does the rest
resource "kubernetes_manifest" "team_app" {
  manifest = {
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "Application"
    metadata = {
      name       = var.team
      namespace  = "argocd"
      finalizers = ["resources-finalizer.argocd.argoproj.io"]
    }
    spec = {
      project = "default"
      source = {
        repoURL        = var.repo_url
        targetRevision = "main"
        path           = "kustomize/base"
      }
      destination = {
        server    = "https://kubernetes.default.svc"
        namespace = kubernetes_namespace_v1.team.metadata[0].name
      }
      syncPolicy = {
        automated = { prune = true, selfHeal = true }
      }
    }
  }
  depends_on = [kubernetes_resource_quota_v1.team] # destroy: app first, then namespace
}
