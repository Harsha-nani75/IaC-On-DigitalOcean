resource "digitalocean_droplet" "example" {
  name   = "iac-droplet"
  region = var.region
  size   = var.droplet_size
  image  = "ubuntu-22-04-x64"

  ssh_keys = [var.ssh_key_id]

  tags = ["iac", "terraform"]

  monitoring = true
}
