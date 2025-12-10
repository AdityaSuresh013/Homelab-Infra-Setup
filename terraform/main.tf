terraform {
  required_providers {
    proxmox = {
      source = "telmate/proxmox"
      version = "3.0.2-rc01"
    }
  }
}

provider "proxmox" {
  pm_api_url            = var.proxmox_api_url       # Proxmox API URL
  pm_user               = var.proxmox_user          # Proxmox username
  pm_password           = var.proxmox_password      # Proxmox password
  pm_tls_insecure       = true                      # Self-signed certificates
}

# ==========================
# 101 (ubuntu-lxc-1)
# 104 (docker-test)
# 105 (k3s-master)
# 106 (k3s-node-01)
# 201 (Gitlab)
# 202 (Ubuntu-DC)
# 204 (Windows-Server)
# 208 (Debian-Server)
# 8000 (Ubuntu-Server-tmpl)
# ===========================

# ====================================== UBUNTU 24.04 LXC ==============================================

resource "proxmox_lxc" "ubuntu_lxc_1" {
  count         = 1  # This will create 1 container
  vmid          = 107 + count.index  # VMID will be 107, 108, 109...
  hostname      = "ubuntu-lxc-${count.index + 1}"
  ostemplate    = "local:vztmpl/ubuntu-24.04-standard_24.04-2_amd64.tar.zst"
  target_node   = "proxmox"
  unprivileged  = false
  start         = true
  onboot        = true
  password      = var.proxmox_password
  ssh_public_keys = var.ssh_public_keys
  cores  = 1
  memory = 1024
  swap   = 1024
  features {
    nesting = true
  }
  rootfs {
    storage = "local-lvm"
    size    = "8G"
  }
  network {
    name      = "eth0"
    bridge    = "vmbr0"
    ip        = "192.168.1.${count.index + 107}/24"  # IP addresses will be 192.168.1.107, 192.168.1.108, etc.
    gw        = "192.168.1.1"
    ip6       = "dhcp"
    type      = "veth"
  }
}

# https://github.com/Telmate/terraform-provider-proxmox/blob/master/examples/lxc_example.tf

# ==================================== QEMU VMS Telmate 3.0.2 ============================================

resource "proxmox_vm_qemu" "ubuntu_dc" {
  count       = 2
  name        = "Ubuntu-VM-${count.index + 1}"
  desc        = "Main Ubuntu DC at ID-202 from cloud-init"
  vmid        = 108 + count.index
  target_node = "proxmox"
  clone       = "Ubuntu-Server-tmpl"   # template name
  full_clone  = true
  os_type     = "cloud-init"
  #agent       = 1
  onboot      = true
  tags        = "DC"

  memory = 4096
  scsihw = "virtio-scsi-pci"
  cpu {
    type    = "host"
    sockets = 1
    cores   = 2
  }
  disk {
    slot    = "scsi0"
    type    = "disk"
    storage = "local-lvm"
    size    = "20G"
  }
  disk {
    slot    = "ide2"
    type    = "cloudinit"
    storage = "local-lvm"
  }
  network {
    id      = 0
    model   = "virtio"
    bridge  = "vmbr0"
  }
  ciuser      = "user"
  cipassword  = var.proxmox_password
  sshkeys     = var.ssh_public_keys
  ipconfig0   = "ip=192.168.1.${count.index + 108}/24,gw=192.168.1.1"
}
