resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_container" "nginx" {

  name = "nginx"

  image = docker_image.nginx.image_id

  restart = "unless-stopped"

  ports {
    internal = 80
    external = 80
  }

  volumes {

    host_path = abspath("${path.module}/nginx.conf")

    container_path = "/etc/nginx/nginx.conf"

    read_only = true
  }

  networks_advanced {
    name = docker_network.ai_network.name
  }

  depends_on = [
    docker_container.webui
  ]
}
