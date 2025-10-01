variable "app1" {
  description = "Configuration for app1"
  type = object({
    app_name  = string
    port      = number
    image_url = string
  })
  default = {
    app_name  = "app1"
    port      = 8001
    image_url = "nginx:latest"
  }
}

variable "app2" {
  description = "Configuration for app2"
  type = object({
    app_name  = string
    port      = number
    image_url = string
  })
  default = {
    app_name  = "app2"
    port      = 8002
    image_url = "nginx:latest"
  }
}

variable "app3" {
  description = "Configuration for app3"
  type = object({
    app_name  = string
    port      = number
    image_url = string
  })
  default = {
    app_name  = "app3"
    port      = 8003
    image_url = "nginx:latest"
  }
}

variable "deploy_app" {
  description = "List of applications to deploy"
  type        = list(string)
  default     = ["app1", "app2", "app3"]
}
