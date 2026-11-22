variable "each_vm" {
  type = list(object({ 
    vm_name     = string
    cpu         = number
    ram         = number
    disk_volume = number 
  }))
  default = [
    {
      vm_name     = "main"
      cpu         = 2
      ram         = 2
      disk_volume = 8
    },
    {
      vm_name     = "replica"
      cpu         = 2
      ram         = 4
      disk_volume = 8
    }
  ]
}

resource "yandex_compute_instance" "db" {
  # Преобразуем список в map, где ключом будет имя ВМ
  for_each = { for vm in var.each_vm : vm.vm_name => vm }

  name        = each.value.vm_name
  platform_id = "standard-v3"
  zone        = var.default_zone
  allow_stopping_for_update = true 
  
  scheduling_policy {
    preemptible = true
  }

  resources {
    cores         = each.value.cpu
    core_fraction = 20 # 20% процессора для экономии
    memory        = each.value.ram
  }

  boot_disk {
    initialize_params {
      # Проверьте, как называется ваш data-блок образа в main.tf (скорее всего ubuntu)
      image_id = data.yandex_compute_image.ubuntu.id 
      size     = each.value.disk_volume
      type     = "network-hdd"  
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    ssh-keys = "ubuntu:${local.ssh_public_key}"
  }
}