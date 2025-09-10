output "droplet_ip" {
  description = "Public IP of the Droplet"
  value       = digitalocean_droplet.example.ipv4_address
}
