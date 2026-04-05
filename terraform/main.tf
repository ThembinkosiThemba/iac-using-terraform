terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.0.0"
    }
  }
}

provider "docker" {}

# Creating a docker image resource
resource "docker_image" "api_image" {
  name         = "my-go-api:latest"
  keep_locally = true
}

# Creating a container resource 
resource "docker_container" "api_container" {
  # FIX: Changed docker.image to docker_image
  image = docker_image.api_image.image_id
  name  = var.container_name
  
  ports {
    internal = 8080
    external = var.external_port
  }
}