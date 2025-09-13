#!/bin/bash

while true; do
    echo "1. Créer un utilisateur"
    echo "2. Supprimer un utilisateur"
    echo "3. Quitter"
    read -p "Choisissez une option: " choix

    case $choix in
        1)
            read -p "Nom d'utilisateur: " username
            read -p "Mot de passe: " -s password
            echo
            useradd -m -s /bin/bash "$username" && echo "$username:$password" | chpasswd && echo "Utilisateur $username créé."
            ;;
        2)
            read -p "Nom d'utilisateur à supprimer: " username
            userdel -r "$username" 2>/dev/null && echo "Utilisateur $username supprimé." || echo "Erreur: utilisateur non trouvé."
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