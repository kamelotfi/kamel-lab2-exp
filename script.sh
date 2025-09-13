#!/bin/bash
read -p "Nom d'utilisateur: " username
read -p "Mot de passe: " -s password
echo
useradd -m -s /bin/bash "$username" && echo "$username:$password" | chpasswd && echo "Utilisateur $username créé."