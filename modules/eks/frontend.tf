resource "kubernetes_deployment_v1" "frontend" {
  metadata {
    name      = "frontend"
    namespace = "mern"
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        role = "frontend"
      }
    }

    template {
      metadata {
        labels = {
          role = "frontend"
        }
      }

      spec {
        container {
          name  = "frontend"
          image = var.frontend_image
          image_pull_policy = "Always"

          port {
            container_port = 3000
          }
        #   liveness_probe {
        #     http_get {
        #       path = "/frontend/"
        #       port = 3000
        #     }
        #     initial_delay_seconds = 3
        #     period_seconds = 10
        #   }
        
            env {
                name = "REACT_APP_API_BASE_URL"
                value = "/backend"
            }
            env {
              name = "NODE_OPTIONS"
              value = "--openssl-legacy-provider"
            }
      }
    }
  }
}
}
resource "kubernetes_service_v1" "frontend" {
  metadata {
    name      = "frontend"
    namespace = "mern"
  }

  spec {
    selector = {
      role = "frontend"
    }

    port {
        name = "frontend-port"
        port        = 3000
        protocol   = "TCP"
        target_port = 3000
    }
    type = "ClusterIP"
  }
}

resource "kubernetes_ingress_v1" "frontend_ingress" {
  metadata {
    name      = "frontend-ingress"
    namespace = "mern"
    annotations = {
      "kubernetes.io/ingress.class" = "alb"
      "alb.ingress.kubernetes.io/listen-ports" = "[{\"HTTP\": 80}]"
      "alb.ingress.kubernetes.io/scheme" = "internet-facing"
      "alb.ingress.kubernetes.io/target-type" = "ip"
      "alb.ingress.kubernetes.io/actions.redirect-to-root" = "{\"Type\":\"redirect\",\"RedirectConfig\":{\"Path\":\"/\"}}"
    }
  }

  spec {
    rule {
      http {
        path {
          path = "/"
          path_type = "Prefix"

          backend {
            service {
              name = kubernetes_service_v1.frontend.metadata[0].name
              port {
                number = 3000
              }
            }
          }
        }
        path {
          path = "/backend"
          path_type = "Prefix"

          backend {
            service {
              name = kubernetes_service_v1.frontend.metadata[0].name
              port {
                number = 3500
              }
            }
          }
        }
      }
    }
  }
  
}