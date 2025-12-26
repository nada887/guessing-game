#!/bin/bash

# Fonction pour compter les fichiers
count_files() {
  ls -1 | wc -l
}

echo "Devinez combien de fichiers se trouvent dans le répertoire actuel :"
read guess

file_count=$(count_files)

while [[ $guess -ne $file_count ]]
do
  if [[ $guess -lt $file_count ]]
  then
    echo "Trop basse ! Essayez encore :"
  else
    echo "Trop haute  ! Essayez encore :"
  fi
  read guess
done

echo "Bravo ! Vous avez deviné le bon nombre de fichiers"
