# 1. Создаем 3 одинаковых дополнительных диска по 1 Гб (в зоне ru-central1-d)
resource "yandex_compute_disk" "extra_disk" {
  count = 3
  name  = "extra-disk-${count.index + 1}"
  type  = "network-hdd"
  zone  = "ru-central1-d"  # <--- ИЗМЕНИЛИ ЗОНУ
  size  = 1
}

# 2. Создаем одиночную ВМ storage (тоже в зоне ru-central1-d)
resource "yandex_compute_instance" "storage" {
  name        = "storage"
  platform_id = "standard-v3"
  zone        = "ru-central1-d"  # <--- ИЗМЕНИЛИ ЗОНУ

  scheduling_policy {
    preemptible = true
  }

  resources {
    cores         = 2
    core_fraction = 20
    memory        = 2
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = "network-hdd"
    }
  }

  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.extra_disk
    content {
      disk_id = secondary_disk.value.id
    }
  }

  network_interface {
    # ВАЖНО: Убедитесь, что у вас есть подсеть в зоне ru-central1-d.
    # Если подсеть одна (в ru-central1-a), Terraform выдаст ошибку.
    # В таком случае посмотрите примечание ниже.
    subnet_id          = yandex_vpc_subnet.develop_d.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    ssh-keys = "ubuntu:${local.ssh_public_key}"
  }

  depends_on = [yandex_compute_disk.extra_disk]
}