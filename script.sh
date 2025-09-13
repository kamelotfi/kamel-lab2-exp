#!/bin/bash

while true; do
    echo "1. Créer un utilisateur"
    echo "2. Supprimer un utilisateur"
    echo "3. Quitter"
    read -p "Choisissez une option: " choix

    case $choix in
        1)
            read -p "Nom d'utilisateur: " username
            if id "$username" &>/dev/null; then
                echo "Erreur: L'utilisateur $username existe déjà."
            else
                read -p "Mot de passe: " -s password
                echo
                useradd -m -s /bin/bash "$username" && echo "$username:$password" | chpasswd && echo "Utilisateur $username créé."
            fi
            ;;
        2)
            read -p "Nom d'utilisateur à supprimer: " username
            if id "$username" &>/dev/null; then
                userdel -r "$username" && echo "Utilisateur $username supprimé."
            else
                echo "Erreur: L'utilisateur $username n'existe pas."
            fi
            ;;
        3)
            echo "Au revoir!"
            exit 0
            ;;
        *)
            echo "Option invalide."
            ;;
    esac
done