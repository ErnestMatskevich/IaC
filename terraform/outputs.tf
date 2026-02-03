output "instance_ip" {
  value = yandex_compute_instance.app_server.network_interface.0.nat_ip_address
}
