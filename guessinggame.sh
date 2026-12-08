#!/bin/bash
# guessinggame.sh : devinez le nombre de fichiers du répertoire actuel

# Retourne le nombre de fichiers dans le répertoire actuel
function count_files {
    ls -1 | wc -l
}

# Vérifie que la saisie est un entier positif
function is_number {
    [[ $1 =~ ^[0-9]+$ ]]
}

nb_files=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while [[ $guess -ne $nb_files ]]
do
    read -p "Entrez votre estimation : " answer

    if ! is_number "$answer"
    then
        echo "Veuillez entrer un nombre entier valide."
    elif [[ $answer -lt $nb_files ]]
    then
        guess=$answer
        echo "Trop bas ! Essayez encore."
    elif [[ $answer -gt $nb_files ]]
    then
        guess=$answer
        echo "Trop haut ! Essayez encore."
    else
        guess=$answer
        echo "Félicitations ! Il y a bien $nb_files fichiers dans ce répertoire."
    fi
done