variable "yc_token" {
  type = string
}

variable "yc_cloud_id" {
  type = string
}

variable "yc_folder_id" {
  type = string
}

variable "zone" {
  type    = string
  default = "ru-central1-b"
}

variable "image_family" {
  type    = string
  default = "ubuntu-2004-lts"
}

variable "vm_name" {
  type    = string
  default = "timezone-server"
}
