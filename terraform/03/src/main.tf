resource "yandex_vpc_network" "develop" {
  name = var.vpc_name
}
resource "yandex_vpc_subnet" "develop" {
  name           = var.vpc_name
  zone           = var.default_zone
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.default_cidr
}

resource "yandex_vpc_subnet" "develop_d" {
  name           = "develop-d"
  zone           = "ru-central1-d"
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = ["10.0.2.0/24"] # другая подсеть, отличная от 10.0.1.0/24
}

locals {
  ssh_public_key = file("~/.ssh/id_ed25519.pub")
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}
