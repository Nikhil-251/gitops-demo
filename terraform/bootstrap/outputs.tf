output "namespace" {
  value = kubernetes_namespace_v1.team.metadata[0].name
}
output "argocd_application" {
  value = kubernetes_manifest.team_app.manifest.metadata.name
}
