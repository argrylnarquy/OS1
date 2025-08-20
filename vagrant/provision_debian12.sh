#!/bin/bash
# Créer l'utilisateur ntan et configurer les permissions sudo
useradd -m -s /bin/bash -G sudo ntan
echo 'ntan ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers
echo 'vagrant ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

# Installation d'OpenSSL
apt-get update
apt-get install -y openssl

set -e

# Mise à jour
sudo apt-get update -y
sudo apt-get install -y ca-certificates curl gnupg lsb-release

# Ajouter la clé GPG officielle de Docker
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo tee /etc/apt/keyrings/docker.asc > /dev/null
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Ajouter le dépôt Docker officiel
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] \
  https://download.docker.com/linux/debian \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
  | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Installer Docker et ses composants
sudo apt-get update -y
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin


# Installation d'Ansible
UBUNTU_CODENAME=jammy
wget -O- "https://keyserver.ubuntu.com/pks/lookup?fingerprint=on&op=get&search=0x6125E2A8C77F2818FB7BD15B93C4A3FD7BB9C367" | sudo gpg --dearmour -o /usr/share/keyrings/ansible-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/ansible-archive-keyring.gpg] http://ppa.launchpad.net/ansible/ansible/ubuntu $UBUNTU_CODENAME main" | sudo tee /etc/apt/sources.list.d/ansible.list
sudo apt update
sudo apt install -y ansible

# Ajout de l'utilisateur vagrant au groupe docker pour éviter de devoir utiliser sudo avec Docker
sudo usermod -aG docker vagrant
