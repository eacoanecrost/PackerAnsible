packer {
  required_plugins {
    docker = {
      version = ">= 1.0.8"
      source  = "github.com/hashicorp/docker"
    }
    ansible = {
      version = ">= 1.1.0"
      source  = "github.com/hashicorp/ansible"
    }
  }
}

source "docker" "ubuntu" {
  image  = "ubuntu:focal"
  commit = true
}

build {
  sources = ["source.docker.ubuntu"]

  provisioner "ansible" {
    playbook_file = "./setup.yml"
    user          = "root"
    extra_arguments = ["--extra-vars", "ansible_ssh_user=root"]
  }

  post-processor "docker-tag" {
    repository = "minha-imagem-local"
    tag        = ["latest"]
  }
}