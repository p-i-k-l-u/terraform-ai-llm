resource "docker_image" "webui" {
  name = "ghcr.io/open-webui/open-webui:main"

}
resource "docker_container" "webui" {
  name  = "open-webui"
  image = docker_image.webui.image_id

  restart = "unless-stopped"
  env = [
    # "OLLAMA_API_KEY=key",
    "OLLAMA_BASE_URL=http://ollama:11434"
  ]
  ports {
    internal = 8080
    # external = 3000
  }
  networks_advanced {
    name = docker_network.ai_network.name
  }
  volumes {
    volume_name    = docker_volume.webui_data.name
    container_path = "/app/backend/data"

  }

  depends_on = [
    docker_container.ollama
  ]

}
