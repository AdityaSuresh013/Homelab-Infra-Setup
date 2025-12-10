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
# 105 (k3s-master)
# 106 (k3s-node-01)
# 107 (k3s-node-02)
# ===========================

# ===========================
# Add to /etc/pve/lxc/id.conf
# lxc.apparmor.profile: unconfined
# lxc.cgroup.devices.allow: a
# lxc.cap.drop:
# lxc.mount.auto: "proc:rw sys:rw"
# ===========================

resource "proxmox_lxc" "k3s-master" {
  count         = 1
  vmid          = 105
  hostname      = "k3s-master"
  ostemplate    = "local:vztmpl/ubuntu-24.04-standard_24.04-2_amd64.tar.zst"
  target_node   = "proxmox"
  unprivileged  = false
  start         = true
  onboot        = true
  password      = var.proxmox_password
  ssh_public_keys = var.ssh_public_keys
  cores  = 1
  memory = 2048
  swap   = 0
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
    ip        = "192.168.1.105/24"
    gw        = "192.168.1.1"
    ip6       = "dhcp"
    type      = "veth"
  }
}

resource "proxmox_lxc" "k3s-node" {
  count         = 1
  vmid          = 106 + count.index
  hostname      = "k3s-node-0${count.index + 1}"
  ostemplate    = "local:vztmpl/ubuntu-24.04-standard_24.04-2_amd64.tar.zst"
  target_node   = "proxmox"
  unprivileged  = false
  start         = true
  onboot        = true
  password      = var.proxmox_password
  ssh_public_keys = var.ssh_public_keys
  cores  = 1
  memory = 2048
  swap   = 0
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
    ip        = "192.168.1.${count.index + 106}/24"
    gw        = "192.168.1.1"
    ip6       = "dhcp"
    type      = "veth"
  }
}