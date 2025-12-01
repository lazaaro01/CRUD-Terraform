terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

# network
resource "docker_network" "dev_network" {
  name = "dev_network"
}

# PostgreSQL
resource "docker_image" "postgres" {
  name = "postgres:15"
}

resource "docker_container" "postgres" {
  name  = "postgres-db"
  image = docker_image.postgres.image_id

  env = [
    "POSTGRES_USER=postgres",
    "POSTGRES_PASSWORD=123455",
    "POSTGRES_DB=tasksdb"
  ]

  ports {
    internal = 5432
    external = 5432
  }

  networks_advanced {
    name = docker_network.dev_network.name
  }
}

# Backend Image
resource "docker_image" "app" {
  name = "mini-backend"
  build {
    context    = "../backend-terraform"
    dockerfile = "../backend-terraform/Dockerfile"
  }
}

# Backend Container
resource "docker_container" "app" {
  name  = "express-app"
  image = docker_image.app.image_id

  ports {
    internal = 3000
    external = 3000
  }

  env = [
    "DB_HOST=localhost",
    "DB_USER=postgres",
    "DB_PASS=123455",
    "DB_NAME=tasksdb"
  ]

  depends_on = [
    docker_container.postgres
  ]

  networks_advanced {
    name = docker_network.dev_network.name
  }
}