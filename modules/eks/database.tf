resource "kubernetes_namespace_v1" "mern" {
  metadata {
    name = "mern"
    labels = {
      name = "mern"
    }
  }
}

resource "kubernetes_secret_v1" "db_credentials" {
  metadata {
    name      = "db-credentials"
    namespace = "mern"
  }
    type = "Opaque"
  data = {
    user = var.db_username
    password = var.db_password
    host = "database"
    database = "school"
  } 
}
resource "kubernetes_persistent_volume_v1" "db_pv" {
    metadata {
        name = "db-pv"
        # namespace = "mern"
    }

    spec {
        capacity = {
            storage = "1Gi"
        }

        access_modes = ["ReadWriteOnce"]

        persistent_volume_reclaim_policy = "Retain"
        storage_class_name = "standard"

        persistent_volume_source {       
            host_path {
                path = "/mnt/data"
            }
        }
    }
}

resource "kubernetes_persistent_volume_claim_v1" "db_pvc" {
  metadata {
    name      = "db-pvc"
    namespace = "mern"
  }

  spec {
    access_modes = ["ReadWriteOnce"]

    resources {
      requests = {
        storage = "1Gi"
      }
    }
    storage_class_name = "standard"
  }
  
}

resource "kubernetes_deployment_v1" "database"  {
  metadata {
    name      = "database"
    namespace = "mern"
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "database"
      }
    }

    template {
      metadata {
        labels = {
          app = "database"
        }
      }

      spec {
        container {
          name  = "mysql"
          image = var.database_image
          # env {
          #   name = "MYSQL_USER"
          #   value_from {
          #     secret_key_ref {
          #       name = kubernetes_secret_v1.db_credentials.metadata[0].name
          #       key  = "user"
          #     }
          #   }
          # }

          env {
            name = "MYSQL_ROOT_PASSWORD"
            value_from {
              secret_key_ref {
                name = kubernetes_secret_v1.db_credentials.metadata[0].name
                key  = "password"
              }
            }
          }

          env {
            name = "MYSQL_DATABASE"
            value_from {
              secret_key_ref {
                name = kubernetes_secret_v1.db_credentials.metadata[0].name
                key  = "database"
              }
            }
          }

          port {
            container_port = 3306
          }

          volume_mount {
            name       = "db-storage"
            mount_path = "/var/lib/mysql"
          }
        }

        volume {
          name = "db-storage"
          persistent_volume_claim {
            claim_name = kubernetes_persistent_volume_claim_v1.db_pvc.metadata[0].name
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "database" {
  metadata {
    name      = "database"
    namespace = "mern"
  }

  spec {
    selector = {
      Role = "database"
    }
    type = "ClusterIP" 

    port {
      port        = 3306
      protocol = "TCP"
      target_port = 3306
    }
  }
}