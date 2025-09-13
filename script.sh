#!/bin/bash

while true; do
    echo "1. Créer un utilisateur"
    echo "2. Quitter"
    read -p "Choisissez une option: " choix

    case $choix in
        1)
            read -p "Nom d'utilisateur: " username
            read -p "Mot de passe: " -s password
            echo
            useradd -m -s /bin/bash "$username" && echo "$username:$password" | chpasswd && echo "Utilisateur $username créé."
            ;;
        2)
            echo "Au revoir!"
            exit 0
            ;;
        *)
            echo "Option invalide."
            ;;
    esac
done