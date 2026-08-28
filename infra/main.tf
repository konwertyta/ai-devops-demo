terraform {
  required_version = ">= 1.6"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.66"
    }
  }
}

# Poswiadczenia czytane ze zmiennych srodowiskowych (PROXMOX_VE_*),
# nigdy nie trzymamy hasel w repozytorium.
provider "proxmox" {
  insecure = true
  ssh {
    agent = false
  }
}

variable "node" {
  description = "Wezel klastra, na ktorym stanie kontener"
  type        = string
  default     = "proxmox1"
}

# Kontener LXC opisany deklaratywnie - agent wygenerowal ten plik z polecenia
# w jezyku naturalnym, a Terraform doprowadza klaster do tego stanu.
resource "proxmox_virtual_environment_container" "ai_demo" {
  node_name     = var.node
  vm_id         = 990
  description   = "Demo utworzone przez agenta AI przez Terraform - artykul JSystems"
  tags          = ["ai-demo", "terraform"]
  unprivileged  = true
  start_on_boot = false
  started       = true

  initialization {
    hostname = "ai-devops-demo"
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  operating_system {
    template_file_id = "nfs-storage:vztmpl/debian-12-standard_12.12-1_amd64.tar.zst"
    type             = "debian"
  }

  cpu {
    cores = 1
  }

  memory {
    dedicated = 1024
  }

  disk {
    datastore_id = "nfs-storage"
    size         = 4
  }

  network_interface {
    name   = "eth0"
    bridge = "vmbr0"
  }
}

output "kontener_id" {
  value = proxmox_virtual_environment_container.ai_demo.vm_id
}

output "kontener_host" {
  value = proxmox_virtual_environment_container.ai_demo.initialization[0].hostname
}
