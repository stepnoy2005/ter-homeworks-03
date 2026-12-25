resource "yandex_compute_instance" "web" {
  count = var.web_vm_config.count

  name        = "${var.web_vm_config.name_prefix}-${count.index + 1}"
  hostname    = "${var.web_vm_config.name_prefix}-${count.index + 1}"
  platform_id = var.web_vm_config.platform_id

  depends_on = [yandex_compute_instance.db]

  resources {
    cores         = var.web_vm_config.cores
    memory        = var.web_vm_config.memory
    core_fraction = var.web_vm_config.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = var.web_vm_config.disk_size
      type     = "network-hdd"
    }
  }

  scheduling_policy {
    preemptible = var.web_vm_config.preemptible
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    nat                = var.web_vm_config.nat
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    serial-port-enable = 1
    ssh-keys           = "ubuntu:${local.ssh_key}"
  }
}
