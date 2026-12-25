###cloud vars
variable "token" {
  type        = string
  description = "OAuth-token; https://cloud.yandex.ru/docs/iam/concepts/authorization/oauth-token"
}

variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-d"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}

variable "vm_image_family" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "Image family for VMs"
}

variable "web_vm_config" {
  type = object({
    count         = number
    name_prefix   = string
    platform_id   = string
    cores         = number
    memory        = number
    core_fraction = number
    disk_size     = number
    preemptible   = bool
    nat           = bool
  })
  default = {
    count         = 2
    name_prefix   = "web"
    platform_id   = "standard-v3"
    cores         = 2
    memory        = 1
    core_fraction = 20
    disk_size     = 5
    preemptible   = true
    nat           = true
  }
}

variable "each_vm" {
  type = list(object({
    vm_name       = string
    cpu           = number
    ram           = number
    disk_volume   = number
    core_fraction = optional(number, 20)
    platform_id   = optional(string, "standard-v3")
  }))
  default = [
    {
      vm_name     = "main"
      cpu         = 2
      ram         = 2
      disk_volume = 5
    },
    {
      vm_name     = "replica"
      cpu         = 2
      ram         = 1
      disk_volume = 5
    }
  ]
}

variable "storage_disk_config" {
  type = object({
    count       = number
    name_prefix = string
    type        = string
    size        = number
  })
  default = {
    count       = 3
    name_prefix = "storage-disk"
    type        = "network-hdd"
    size        = 1
  }
}

variable "storage_vm_config" {
  type = object({
    name          = string
    platform_id   = string
    cores         = number
    memory        = number
    core_fraction = number
    disk_size     = number
    disk_type     = string
    preemptible   = bool
    nat           = bool
  })
  default = {
    name          = "storage"
    platform_id   = "standard-v3"
    cores         = 2
    memory        = 1
    core_fraction = 20
    disk_size     = 5
    disk_type     = "network-hdd"
    preemptible   = true
    nat           = true
  }
}
