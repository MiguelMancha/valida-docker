group "default" {
  targets = ["webapp-dev", "webapp-prod"]
}

target "webapp-dev" {
  context = "."
  dockerfile = "Dockerfile"
  tags = ["mi-app:dev"]
  args = { NODE_ENV = "development" }
}

target "webapp-prod" {
  context = "."
  dockerfile = "Dockerfile"
  tags = ["mi-app:latest"]
  args = { NODE_ENV = "production" }
}