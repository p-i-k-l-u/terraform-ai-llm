resource "docker_image" "ollama" {
  name = "ollama/ollama:latest"
}

resource "docker_container" "ollama" {
  name  = "ollama"
  image = docker_image.ollama.image_id

  restart = "unless-stopped"

  ports {
    internal = 11434
    external = 11434
  }

  networks_advanced {
    name = docker_network.ai_network.name

  }

  volumes {
    volume_name    = docker_volume.ollama_data.name
    container_path = "/root/.ollama"
  }
}
