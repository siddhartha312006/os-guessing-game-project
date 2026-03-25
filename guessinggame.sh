#!/bin/bash

function file_count {
    echo $(ls -1 | wc -l)
}

echo "Welcome to Guessing Game!"

count=$(file_count)
guess=-1

while [[ $guess -ne $count ]]
do
    echo "How many files are in the current directory?"
    read guess

    if [[ $guess -lt $count ]]
    then
        echo "Your guess is too low. Try again."
    elif [[ $guess -gt $count ]]
    then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! You guessed correctly!"
    fi
done
