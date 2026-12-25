resource "yandex_compute_disk" "storage_disks" {
  count = var.storage_disk_config.count

  name = "${var.storage_disk_config.name_prefix}-${count.index + 1}"
  type = var.storage_disk_config.type
  zone = var.default_zone
  size = var.storage_disk_config.size
}

resource "yandex_compute_instance" "storage" {
  name        = var.storage_vm_config.name
  hostname    = var.storage_vm_config.name
  platform_id = var.storage_vm_config.platform_id

  resources {
    cores         = var.storage_vm_config.cores
    memory        = var.storage_vm_config.memory
    core_fraction = var.storage_vm_config.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = var.storage_vm_config.disk_size
      type     = var.storage_vm_config.disk_type
    }
  }

  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.storage_disks
    content {
      disk_id = secondary_disk.value.id
    }
  }

  scheduling_policy {
    preemptible = var.storage_vm_config.preemptible
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    nat                = var.storage_vm_config.nat
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    serial-port-enable = 1
    ssh-keys           = "ubuntu:${local.ssh_key}"
  }
}
