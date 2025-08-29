
resource "digitalocean_project" "dolhs" {
    name = "DOLHS"
    description = "DOLHS"
    purpose = "Playground"
    environment = "development"
    resources = [digitalocean_droplet.client.urn,]
}

resource "digitalocean_tag" "dolhs_tag" {
  name = "dolhs"
}

resource "digitalocean_vpc" "dolhs_vpc" {
  name = "terreform-dolhs-vpc"
  region = "fra1"
  ip_range = "10.4.0.0/24"
}

resource "digitalocean_droplet" "client" {
  name = "dolhs-server"
  size = "s-1vcpu-1gb"
  image = "ubuntu-20-04-x64"
  region = "fra1"
  vpc_uuid = digitalocean_vpc.dolhs_vpc.id
  tags = [digitalocean_tag.dolhs_tag.id]
  ssh_keys = [digitalocean_ssh_key.dolhs_ssh.id]
  monitoring = true
  user_data = file("./files/cloud-config.yml")
  provisioner "local-exec" {
    command = "echo \"Ustawienie INVENTORY\"; cat << EOF > ./inventories/prod/prod.yml\nservers:\n  children:\n    digitalocean:\n      hosts:\n        client-digitalocean:\n          ansible_host: ${digitalocean_droplet.client.ipv4_address}\n          ansible_ssh_private_key_file: /home/windows/.ssh/dolhs\n    lokalnie:\n      hosts:\n        mojkomputer:\n          ansible_connection: local\nEOF"
  }
  provisioner "local-exec" {
    command = "./www-start.sh"
  }
}

resource "digitalocean_firewall" "dolhs_firewall" {
  name = "dolhs-firewall"
  tags = [digitalocean_tag.dolhs_tag.id]

  inbound_rule {
    protocol         = "tcp"
    port_range       = "22"
    source_addresses = ["31.179.133.30/32"]
  }

  inbound_rule {
    protocol         = "icmp"
    source_addresses = ["31.179.133.30/32"]
  }

  inbound_rule {
    protocol           = "tcp"
    port_range         = "1-65535"
    source_addresses   = ["31.179.133.30/32"]
    source_droplet_ids = [digitalocean_droplet.client.id]
  }

  inbound_rule {
    protocol           = "udp"
    port_range         = "1-65535"
    source_addresses   = ["31.179.133.30/32"]
    source_droplet_ids = [digitalocean_droplet.client.id]
  }

  outbound_rule {
    protocol              = "tcp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "udp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "icmp"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }
}

resource "digitalocean_ssh_key" "dolhs_ssh" {
  name       = "dolhs-wsl"
  public_key = file("./files/dolhs.pub")
}

output "client_ip_addresses" {
  value = "${digitalocean_droplet.client.ipv4_address}"
}