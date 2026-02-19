# main.tf

terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

# Pull the latest nginx image
resource "docker_image" "nginx" {
  name = "nginx:latest"
}

# Run an nginx container
resource "docker_container" "nginx" {
  name  = "my-nginx"
  image = docker_image.nginx.name  # <-- corrected attribute
  ports {
    internal = 80
    external = 8080
  }
}
