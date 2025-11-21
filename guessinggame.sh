#!/usr/bin/env bash

# Function to count number of files in the current directory
function file_count {
  echo $(ls -1 | wc -l)
}

# Actual number of files
correct_count=$(file_count)

echo "Welcome to the Guessing Game!"
echo "Try to guess how many files are in the current directory."

# Main loop
while true; do
  read -p "Enter your guess: " guess

  # Ensure the input is a number
  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid number!"
    continue
  fi

  if [[ $guess -lt $correct_count ]]; then
    echo "Too low! Try again."
  elif [[ $guess -gt $correct_count ]]; then
    echo "Too high! Try again."
  else
    echo "🎉 Congratulations! You guessed correctly — there are $correct_count files!"
    break
  fi
done
