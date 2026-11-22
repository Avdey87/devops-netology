resource "local_file" "ansible_inventory" {
  # Генерируем содержимое файла из шаблона
  content = templatefile("${path.module}/hosts.tftpl", {
    
    # Формируем список объектов для веб-серверов (count = 2)
    webservers = [
      for vm in yandex_compute_instance.web : {
        name = vm.name
        ip   = vm.network_interface[0].nat_ip_address
        fqdn = vm.fqdn
      }
    ]
    
    # Формируем список объектов для баз данных (for_each)
    databases = [
      for vm in yandex_compute_instance.db : {
        name = vm.name
        ip   = vm.network_interface[0].nat_ip_address
        fqdn = vm.fqdn
      }
    ]
    
    # Передаем данные для одиночной ВМ storage
    storage = {
      name = yandex_compute_instance.storage.name
      ip   = yandex_compute_instance.storage.network_interface[0].nat_ip_address
      fqdn = yandex_compute_instance.storage.fqdn
    }
  })

  # Имя файла, который появится в папке
  filename = "${path.module}/inventory.ini"
}