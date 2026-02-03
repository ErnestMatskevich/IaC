terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

provider "yandex" {
  token     = var.yc_token
  cloud_id  = var.yc_cloud_id
  folder_id = var.yc_folder_id
  zone      = var.zone
}

# Получаем последний Ubuntu образ
data "yandex_compute_image" "ubuntu" {
  family = var.image_family
}

# Создаем сеть
data "yandex_vpc_network" "default" {
  name = "default"
}

# Создаем подсеть
data "yandex_vpc_subnet" "default" {
  name = "default-ru-central1-b"
}

# Создаем VM
resource "yandex_compute_instance" "app_server" {
  name = var.vm_name

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 10
    }
  }

  network_interface {
    subnet_id = data.yandex_vpc_subnet.default.id
    nat       = true
  }

  metadata = {
    ssh-keys = "ubuntu:${file("C:/Users/Ernest/.ssh/id_rsa.pub")}"
  }
}
