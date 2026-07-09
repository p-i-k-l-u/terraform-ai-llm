output "webui_url" {
  value = "http://localhost:${var.webui_port}"
}

output "ollama_api" {
  value = "http://localhost:11434"
}

output "application" {
  value = "http://localhost"
}

output "prometheus" {
  value = "http://localhost:9090"
}

output "grafana" {
  value = "http://localhost:3001"
}

output "cadvisor" {
  value = "http://localhost:8081"
}
