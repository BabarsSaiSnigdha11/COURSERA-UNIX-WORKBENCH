#!/usr/bin/env bash
# guessinggame.sh

# Function to count number of files in current directory
function file_count {
    echo $(ls -1 | wc -l)
}

# Store actual number of files
num_files=$(file_count)

echo "Welcome to the Guessing Game!"
echo "Can you guess how many files are in the current directory?"

# Loop until user guesses correctly
while true
do
    read -p "Enter your guess: " guess

    # Check if guess is a number
    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number!"
        continue
    fi

    if [[ $guess -lt $num_files ]]
    then
        echo "Too low! Try again."
    elif [[ $guess -gt $num_files ]]
    then
        echo "Too high! Try again."
    else
        echo "🎉 Congratulations! You guessed it right."
        break
    fi
done
