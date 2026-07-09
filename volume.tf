resource "docker_volume" "ollama_data" {
  name = "ollama_data"
}
resource "docker_volume" "webui_data" {
  name = "webui_data"
}
