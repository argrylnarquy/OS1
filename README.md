# OS_2024_2025

## Getting started

## comment utiliser mon dossier des exos

#### Génération des clés

- ssh-keygen -t rsa -b 2048 -f ~/.ssh/ansible_key -N ""

#### partage des clés

ssh-copy-id -i ~/.ssh/ansible_key.pub vagrant@192.168.2.23  # Pour Debian
ssh-copy-id -i ~/.ssh/ansible_key.pub vagrant@192.168.2.22  # Pour Arch Linux
ssh-copy-id -i ~/.ssh/ansible_key.pub vagrant@192.168.2.21  # Pour Fedora


eval "$(ssh-agent -s)"
ssh-add ~/.ssh/ansible_key  # ajouter un eval pour la connexion en SSH


ansible all -m ping -i ~/dossier_partage/ansible_labo2/inventories/inventory.yml


- ansible-playbook -i ~/dossier_partage/ansible_labo2/inventories/inventory.yml ~/dossier_partage/ansible_labo2/playbooks/display_distribution.yml

- sudo systemctl stop firewalld
pour le pre feu pour que nmap puisse le voir

- ~/dossier_partage/ansible_labo2/scripts/dynamic_inventory.sh
pour le fichier script de l'inventaire dynamique

- ansible-inventory -i ~/dossier_partage/ansible_labo2/scripts/dynamic_inventory.sh --list
pour lancer le script dynamique avec ansible

| Commande                                           | Description                                        |
|----------------------------------------------------|----------------------------------------------------|
| `ansible all -m command -a "uptime"`               | Affiche le temps d’activité des machines.          |
| `ansible all -m command -a "tail -n 3 /var/log/auth.log"` | Affiche les 3 dernières lignes du log de connexion. |
| `ansible all -m command -a "touch /tmp/moi"`       | Crée un fichier nommé `moi`.                       |
| `ansible all -m command -a "whoami"`               | Affiche l'utilisateur connecté.                    |
| `ansible all -m command -a "whoami" -b`            | Affiche l'utilisateur avec élévation de privilèges.|

- ansible-lint ~/dossier_partage/ansible_labo2/playbooks/configure_nginx.yml
- yamllint ~/dossier_partage/ansible_labo2/playbooks/configure_nginx.yml
- ansible-playbook --syntax-check ~/dossier_partage/ansible_labo2/playbooks/configure_nginx.yml
- ansible-inventory -i ~/dossier_partage/ansible_labo2/inventories/inventory.yml --list

pour les vérification des commandes
0334cdc (mon premier commit sur git)


- ansible-playbook -i inventories/inventory.yml playbooks/setup_services.yml

- ansible-playbook -i inventories/inventory.yml playbooks/setup_services.yml --tags update
- ansible-playbook -i inventories/inventory.yml playbooks/setup_services.yml --tags install
-ansible-playbook -i inventories/inventory.yml playbooks/setup_services.yml --tags start

pour l'installation de samba on utilisera le --tags samba et pour maraiDB le tags mariadb


# exercice sur docker

- lancer l'image
* sudo docker build -t image_nomprenom .*

- voir la taille de l'imlage
  *sudo docker images | grep image_nomprenom*
- création du volume
*docker volume create volume_NomPrenom*

docker run -d \
  -p 8080:80 \                     # Mapping du port 80 (conteneur) vers 8080 (VM)
  -v volume_NomPrenom:/mon_volume \ # Montage du volume
  --name container_nomprenom \      # Nom du conteneur
  image_nompremon

# network
sudo docker network create \
  --driver bridge \
  --subnet=192.168.1.0/24 \
  --gateway=192.168.1.254 \
  --ip-range=192.168.1.0/28 \
  net_NomPrenom
Explication :

--driver bridge : Définit le type de réseau comme un réseau pont.
--subnet=192.168.1.0/24 : Définit le sous-réseau.
--gateway=192.168.1.254 : Définit la passerelle comme la dernière adresse du sous-réseau.
--ip-range=192.168.1.0/28 : Limite les adresses disponibles aux 16 premières IP (de 192.168.1.1 à 192.168.1.15).

######## connecter le container au réseau

- sudo docker network connect net_NomPrenom container_nomprenom

### connaistre l'addresse ip du container_nomprenom

sudo docker inspect -f '{{range.NetworkSettings.Networks}}{{.IPAddress}}{{end}}' container_nomprenom
#### Lance un deuxième conteneur sur le même réseau pour qu'il puisse accéder au site web du premier

- sudo docker run -it --net=net_NomPrenom --name client_container debian:bullseye-slim bash

#### installer curl dans le container par la suite
-apt-get update && apt-get install -y curl

#### tester l'accès au container par son nom étant dans le container client

 curl http://container_nomprenom


sudo docker build -t db_image .

sudo docker build -t sql_client_image .

sudo docker network create \
  --driver bridge \
  --subnet=192.168.1.0/24 \
  --ip-range=192.168.1.0/28 \
  --gateway=192.168.1.254 \
  net_NomPrenom

sudo docker run -d \
  --name db_container \
  --net=net_NomPrenom \
  -v DB:/var/lib/mysql \
  db_image


sudo docker run -it \
  --name sql_client \
  --net=net_NomPrenom \
  sql_client_image \
  mysql -h db_container -utestuser -ptestpassword -D testdb


SELECT * FROM users;

#### stopper tous les conflits avec samba
sudo systemctl stop smbd nmbd winbind
sudo systemctl disable smbd nmbd winbind

#### redemarrer samba par la suite
sudo systemctl restart samba-ad-dc
sudo systemctl status samba-ad-dc

nameserver 127.0.0.1

search argryl.linux


après avoir réinstaller les machines on doit faire cette commande pour éviter les conflits entre les anciennes clés

 ssh-keygen -f "/home/vagrant/.ssh/known_hosts" -R "192.168.2.23"
 ssh-keygen -f "/home/vagrant/.ssh/known_hosts" -R "debian"

### 1 Vérifier les utilisateurs dans Samba

sudo samba-tool user list

### 2 Vérifier les groupes et leurs membres

sudo samba-tool group listmembers itguy
sudo samba-tool group listmembers accountant

docker network create \
  --driver bridge \
  --subnet 192.168.1.0/24 \
  --gateway 192.168.1.254 \
  --ip-range 192.168.1.0/28 \
  net_NomPrenom

docker run -d \
  --name web_NomPrenom \
  --network net_NomPrenom \
  --ip 192.168.1.10 \
  image_NomPrenom

docker run -it --rm \
  --name client_NomPrenom \
  --network net_NomPrenom \
  debian bash

apt-get update && apt-get install -y curl
curl http://web_NomPrenom

apk add --no-cache curl
curl http://web_test




FROM alpine AS build
RUN apk update & apk add -update alpine-sdk
RUN mkdir /app
WORKDIR /app
COPY . /app
RUN mkdir bin
RUN gcc -Wall hello.c -o bin/hello

FROM alpine
COPY -from=build /app/bin/hello /app/hello
CMD /app/hello




docker run --rm -it frontend-image whoami pour voir que ce n'est pas root qui est entrain de faire

docker exec -it <container_id> whoami














# lorsque mon archlinux me dérange

(Optionnel mais utile) Sync l’horloge

sudo timedatectl set-ntp true


Réinitialiser/peupler le keyring

sudo pacman-key --init
sudo pacman-key --populate archlinux


Mettre à jour le paquet des clés d’abord

sudo pacman -Syy --noconfirm archlinux-keyring


Si une clé manque encore, récupère-la puis signe-la localement # si et seulement si

sudo pacman-key --keyserver hkp://keyserver.ubuntu.com:80 --recv-keys F05E8C12131AEB5E
sudo pacman-key --lsign-key F05E8C12131AEB5E


Relance la mise à jour complète

sudo pacman -Syu --noconfirm
sudo pacman -S --noconfirm python
sudo reboo


# je peux aussi chiffrer mon mot de passe pour le bootstrap

openssl passwd -6 'alice1234'
# -> copie la chaîne qui commence par $6$...


# Serveur rsyslog

Modifier la configuration /etc/rsyslog.conf

Décommenter ou ajouter les lignes pour activer l’écoute UDP sur le port choisi :

module(load="imudp")
input(type="imudp" port="514")



# Syslog

## sur le serveur debian

sudo apt update
sudo apt install -y rsyslog

ansible-galaxy search rsyslog

ansible-galaxy role install robertdebock.rsyslog -p ./roles

ansible-playbook -i ~/dossier_partage/ansible_labo2/inventories/inventory.yml playbook_rsys.yml --ask-become-pass

3. Vérifier côté clients (fedora/archlinux)

Connecte-toi à un des clients et vérifie que rsyslog tourne :

systemctl status rsyslog


Regarde aussi si la conf de forwarding a été générée :

cat /etc/rsyslog.conf | grep 192.168.2.23


Tu devrais voir une ligne du type :

*.* @192.168.2.23:514


(@ = UDP, @@ = TCP).

📡 4. Vérifier côté serveur (ton logserver : 192.168.2.23)

Vérifie que le serveur écoute bien sur 514 :

sudo ss -lunpt | grep 514


Vérifie que rsyslog tourne :

systemctl status rsyslog


Surveille les logs en direct :

sudo tail -f /var/log/syslog   # (Debian/Ubuntu)
# ou
sudo tail -f /var/log/messages # (Fedora/RedHat)

🧪 5. Faire un test

Depuis un client (fedora/archlinux), tape :

logger -p local7.info "Test log depuis $(hostname)"


👉 Ensuite, retourne sur le serveur 192.168.2.23 et regarde :

sudo tail -n 20 /var/log/syslog


Tu devrais voir apparaître une ligne avec ton message :

Aug 20 19:55 archlinux Test log depuis archlinux