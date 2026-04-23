terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  # За замовчуванням Terraform знайде локальний Docker сокет
}

resource "docker_image" "nginx" {
  name         = "nginx:1.25-alpine"
  keep_locally = false
}

resource "docker_container" "nginx_container" {
  image = docker_image.nginx.image_id
  name  = "lab08-nginx-${var.student_name}"

  ports {
    internal = 80
    external = 8081
  }

  networks_advanced {
    name = docker_network.lab_net.name
  }
}
resource "docker_network" "lab_net" {
  name = "lab08-net-${var.student_name}"
}

