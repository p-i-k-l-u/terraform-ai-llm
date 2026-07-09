resource "null_resource" "download_model" {
  triggers = {
    model = "qwen2.5:1.5b"
  }

  depends_on = [docker_container.ollama]

  provisioner "local-exec" {
    command = <<EOT
        docker exec ollama ollama pull qwen2.5:1.5b
        EOT

  }

}
