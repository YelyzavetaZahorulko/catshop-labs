terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

locals {
  digest       = split("@", var.image)[1]
  database_url = "postgresql://catshop:${urlencode(var.db_password)}@${var.name}-db:5432/catshop"

  # Same fields and same format as config_hash() in app.py
  config_hash = substr(sha256(jsonencode({
    log_level     = var.log_level
    cat_greeting  = var.cat_greeting
    cats_per_page = var.cats_per_page
    app_secret    = substr(sha256(var.app_secret), 0, 12)
    database      = substr(sha256(local.database_url), 0, 12)
  })), 0, 16)
}

resource "docker_network" "private" {
  name = "catshop-${var.name}"
}

resource "docker_volume" "db" {
  name = "catshop-${var.name}-db"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_image" "app" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "db" {
  name    = "${var.name}-db"
  image   = docker_image.postgres.image_id
  restart = "unless-stopped"

  env = [
    "POSTGRES_DB=catshop",
    "POSTGRES_USER=catshop",
    "POSTGRES_PASSWORD=${var.db_password}",
  ]

  networks_advanced {
    name = docker_network.private.id
  }

  volumes {
    volume_name    = docker_volume.db.name
    container_path = "/var/lib/postgresql/data"
  }
}

resource "docker_container" "app" {
  count = var.app_count

  name     = "${var.name}-app-${count.index}"
  hostname = "${var.name}-app-${count.index}"
  image    = docker_image.app.image_id
  restart  = "unless-stopped"

  env = [
    "APP_ENV=${var.name}",
    "INSTANCE_ID=${var.name}-app-${count.index}",
    "IMAGE_DIGEST=${local.digest}",
    "LOG_LEVEL=${var.log_level}",
    "CAT_GREETING=${var.cat_greeting}",
    "CATS_PER_PAGE=${var.cats_per_page}",
    "APP_SECRET=${var.app_secret}",
    "DATABASE_URL=${local.database_url}",
  ]

  networks_advanced {
    name = docker_network.private.id
  }

  depends_on = [docker_container.db]
}

# The only container in both networks: the front door reaches the proxy,
# and nothing outside this environment reaches the app or the database.
resource "docker_container" "proxy" {
  name    = "${var.name}-proxy"
  image   = docker_image.nginx.image_id
  restart = "unless-stopped"

  networks_advanced {
    name = docker_network.private.id
  }

  networks_advanced {
    name = var.edge_network
  }

  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", {
      backends = docker_container.app[*].name
    })
  }
}
