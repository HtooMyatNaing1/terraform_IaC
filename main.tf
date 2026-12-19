terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "random_string" "name_suffix" {
  length = 4
  special = false
  lower = true
  upper = false
}

resource "random_string" "name_suffix_1" {
  length = 4
  special = false
  lower = true
  upper = false
}

# Pulls the image
resource "docker_image" "to-do-app" {
  name = "thihathura/to-do-app:latest"
}

resource "docker_container" "to-do-container" {
  image = docker_image.to-do-app.image_id
  name = "to-do-app-${random_string.name_suffix.id}"
  ports {
    internal = 3000
    # external = 3000
  }
}

resource "docker_container" "to-do-container-1" {
  image = docker_image.to-do-app.image_id
  name = "to-do-app-${random_string.name_suffix_1.id}"
  ports {
    internal = 5000
    # external = 3000
  }
}

output "container_info" {
  value = join(" ", [docker_container.to-do-container.name, join(":", [docker_container.to-do-container.network_data[0].ip_address, docker_container.to-do-container.ports[0].external])])
}

output "container_info_1" {
  value = join(" ", [docker_container.to-do-container-1.name, join(":", [docker_container.to-do-container-1.network_data[0].ip_address, docker_container.to-do-container-1.ports[0].external])])
}