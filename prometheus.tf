resource "docker_image" "prometheus" {
  name = "prom/prometheus:latest"
}

resource "docker_container" "prometheus" {

  name = "prometheus"

  image = docker_image.prometheus.image_id

  restart = "unless-stopped"

  ports {
    internal = 9090
    external = 9090
  }

  networks_advanced {
    name = docker_network.ai_network.name
  }

  volumes {

    host_path = abspath("${path.module}/prometheus.yml")

    container_path = "/etc/prometheus/prometheus.yml"

    read_only = true
  }

  depends_on = [
    docker_container.cadvisor
  ]
}
