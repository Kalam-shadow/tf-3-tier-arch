resource "kubernetes_deployment_v1" "backend" {
  metadata {
    name      = "backend"
    namespace = "mern"
    labels = {
        role = "backend"
        env = "dev"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        role = "backend"
      }
    }

    template {
      metadata {
        labels = {
          role = "backend"
        }
      }

      spec {
        container {
          name  = "backend"
          image = var.backend_image
          image_pull_policy = "Always"

          port {
            container_port = 3500
          }
          liveness_probe {
            http_get {
              path = "/backend/"
              port = 3500
            }
            initial_delay_seconds = 3
            period_seconds = 10
          }
          env {
            name = "host"
            value_from {
              secret_key_ref {
                name = kubernetes_secret_v1.db_credentials.metadata[0].name
                key = "host"
              }
            }
          }
          env {
            name = "user"
            value_from {
              secret_key_ref {
                name = kubernetes_secret_v1.db_credentials.metadata[0].name
                key = "user"
              }
            }
        }
          env {
            name = "password"
            value_from {
              secret_key_ref {
                name = kubernetes_secret_v1.db_credentials.metadata[0].name
                key = "password"
              }
            }
          }
          env {
            name = "database"
            value_from {
              secret_key_ref {
                name = kubernetes_secret_v1.db_credentials.metadata[0].name
                key = "database"
              }
            }
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "backend" {
  metadata {
    name      = "backend"
    namespace = "mern"
  }

  spec {
    selector = {
      role = "backend"
    }

    port {
        name = "backend-port"
        port        = 80
        protocol = "TCP"
        target_port = 3500
    }
  }
}