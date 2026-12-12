data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2404-lts"
}

resource "yandex_compute_instance" "vm" {
  for_each = {
    bastion = "10.10.0.10"
    web-1   = "10.10.0.11"
    web-2   = "10.10.0.12"
  }

  name        = each.key
  hostname    = each.key
  platform_id = "standard-v3"
  zone        = "ru-central1-a"

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      type     = each.key == "bastion" ? "network-ssd" : "network-hdd"
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 10
    }
  }

  network_interface {
    subnet_id  = yandex_vpc_subnet.subnet.id
    ip_address = each.value
    nat        = each.key == "bastion"

    security_group_ids = [
      each.key == "bastion" ?
      yandex_vpc_security_group.bastion.id :
      yandex_vpc_security_group.web.id
    ]
  }

  metadata = merge(
    {
      ssh-keys = "ubuntu:${file(pathexpand("~/.ssh/hw4.pub"))}"
    },
    each.key == "bastion" ? {} : {
      user-data = file("${path.module}/cloud-init.yaml")
    }
  )
}

output "bastion_ip" {
  value = yandex_compute_instance.vm["bastion"].network_interface[0].nat_ip_address
}
