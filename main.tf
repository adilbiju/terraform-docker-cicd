
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

# Create a custom Docker network
resource "docker_network" "app_net" {
  name   = "app-network"
  driver = "bridge"
}


data "docker_image" "nginx" {
  name = "validation-web:latest"
}

# Download the Alpine Linux image
resource "docker_image" "alpine" {
  name         = "alpine:3.22"
  keep_locally = false
}

# Create the Nginx web server
resource "docker_container" "web" {
  name  = "web"
  image = data.docker_image.nginx.id

  networks_advanced {
    name = docker_network.app_net.name
  }

  ports {
    internal = 80
    external = 8080
    ip       = "127.0.0.1"
  }
}

# Create the Alpine test client
resource "docker_container" "test_client" {
  name  = "test-client"
  image = docker_image.alpine.image_id

  command = ["tail", "-f", "/dev/null"]

  networks_advanced {
    name = docker_network.app_net.name
  }
}
