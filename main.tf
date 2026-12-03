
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

# Download the Nginx image
resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = false
}

# Download the Alpine Linux image
resource "docker_image" "alpine" {
  name         = "alpine:3.22"
  keep_locally = false
}

# Create the Nginx web server
resource "docker_container" "web" {
  name  = "web"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.app_net.name
  }

  ports {
    internal = 80
    external = 8080
    ip       = "127.0.0.1"
  }

  volumes {
    host_path      = abspath("${path.module}/index.html")
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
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
