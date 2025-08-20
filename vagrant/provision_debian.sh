#!/bin/bash

# Mettre à jour les paquets et installer rsync, openssl, et python3
sudo apt-get update
sudo apt-get install -y rsync openssl python3 sudo

# Créer l'utilisateur 'ntan' et l'ajouter au groupe sudo
sudo useradd -m -s /bin/bash -G sudo ntan
echo 'ntan ALL=(ALL) NOPASSWD:ALL' | sudo tee -a /etc/sudoers
echo 'vagrant ALL=(ALL) NOPASSWD:ALL' | sudo tee -a /etc/sudoers

# Ajout de l'utilisateur vagrant au groupe docker pour éviter de devoir utiliser sudo avec Docker
sudo usermod -aG docker vagrant
