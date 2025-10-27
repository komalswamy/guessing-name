#!/bin/bash

# guessinggame.sh - A simple number guessing game for the Unix Workbench assignment.

# This script asks the user to guess the number of files in the current directory.
# It uses a loop to continue until the correct guess, provides high/low feedback,
# and congratulates on success. Includes one function, one loop, and if statements.

# Function to check the user's guess and provide feedback.
# Parameters: $1 - user's guess, $2 - actual number of files.
check_guess() {
    local guess=$1
    local actual=$2
    
    if [[ $guess -lt $actual ]]; then
        echo "Your guess is too low!"
    elif [[ $guess -gt $actual ]]; then
        echo "Your guess is too high!"
    else
        echo "Congratulations! You guessed the correct number of files."
        return 0  # Correct guess
    fi
    return 1  # Incorrect guess
}

# Main game logic.
main() {
    # Count the number of regular files in the current directory (excluding directories and hidden files).
    local num_files=$(ls -l | grep '^-' | wc -l)
    
    echo "Welcome to the Guessing Game!"
    echo "Guess the number of files in the current directory (it is $num_files, but don't peek!)."
    
    while true; do
        read -p "Enter your guess: " guess
        
        # Validate input is a number.
        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid number."
            continue
        fi
        
        # Check the guess using the function.
        if check_guess "$guess" "$num_files"; then
            break  # Exit loop on correct guess.
        fi
    done
    
    echo "Thanks for playing!"
}

# Start the game.
main
