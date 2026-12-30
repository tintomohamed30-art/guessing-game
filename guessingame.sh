#!/usr/bin/env bash

compter_fichiers() {
    find . -maxdepth 1 -type f | wc -l
}

nombre_fichiers=$(compter_fichiers)
estimation=-1

echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [ "$estimation" -ne "$nombre_fichiers" ]; do
    read -r -p "Votre estimation : " estimation
    if ! [[ "$estimation" =~ ^[0-9]+$ ]]; then
        echo "Veuillez saisir un nombre entier."
    elif [ "$estimation" -lt "$nombre_fichiers" ]; then
        echo "Trop basse, réessayez."
    elif [ "$estimation" -gt "$nombre_fichiers" ]; then
        echo "Trop haute, réessayez."
    fi
done

echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers : $nombre_fichiers."
