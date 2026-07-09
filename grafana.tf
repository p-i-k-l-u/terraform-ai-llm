resource "docker_volume" "grafana_data" {
  name = "grafana-data"

}

resource "docker_image" "grafana" {
  name = "grafana/grafana:latest"

}

resource "docker_container" "grafana" {
  name    = "grafana"
  image   = docker_image.grafana.image_id
  restart = "unless-stopped"


  ports {
    internal = 3000
    external = 3001

  }

  volumes {
    volume_name    = docker_volume.grafana_data.name
    container_path = "/var/lib/grafana"

  }
  networks_advanced {
    name = docker_network.ai_network.name
  }
  depends_on = [
    docker_container.prometheus
  ]

}
