#!/usr/bin/env bash
# File: guessinggame.sh

function demander_nombre {
    echo "Combien de fichiers se trouvent dans le répertoire actuel ?"
    read reponse
}

nombre_fichiers=$(ls -1 | wc -l)
reponse=-1

while [[ $reponse -ne $nombre_fichiers ]]
do
    demander_nombre
    if [[ $reponse -lt $nombre_fichiers ]]
    then
        echo "Trop bas ! Essaie encore."
    elif [[ $reponse -gt $nombre_fichiers ]]
    then
        echo "Trop haut ! Essaie encore."
    else
        echo "Félicitations ! Tu as trouvé le bon nombre de fichiers."
    fi
done