variable "proxmox_api_url" {
  description = "The Proxmox API URL"
  type        = string
  default     = "https://192.168.1.17:8006/api2/json"
}

variable "proxmox_user" {
  description = "Proxmox username"
  type        = string
  default     = "root@pam"
}

variable "proxmox_password" {
  description = "Proxmox password"
  type        = string
  sensitive   = true
}

variable "proxmox_token_id" {
  description = "Proxmox Token ID"
  type        = string
  sensitive   = true
}

variable "proxmox_token_secret" {
  description = "Proxmox password"
  type        = string
  sensitive   = true
}

variable "ssh_public_keys" {
  description = "SSH public key"
  type        = string
  sensitive   = true
}