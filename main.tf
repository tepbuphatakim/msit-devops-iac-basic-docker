terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

locals {
  app_configs = {
    app1 = var.app1
    app2 = var.app2
    app3 = var.app3
  }
}

# Use for_each to create containers for each app in the deploy list
resource "docker_container" "apps" {
  for_each = { for app in var.deploy_app : app => local.app_configs[app] }

  name  = each.value.app_name
  image = each.value.image_url

  ports {
    internal = 80              # Internal port (usually 80 for web apps)
    external = each.value.port # External port from variable
  }

  # Optional: Add restart policy
  restart = "unless-stopped"
}

# Output information about deployed containers
output "deployed_apps" {
  description = "Information about deployed applications"
  value = {
    for app, container in docker_container.apps : app => {
      name  = container.name
      port  = container.ports[0].external
      image = container.image
    }
  }
}
