#!/bin/bash

# This script analyzes auth.log and counts invalid SSH login usernames.
# It extracts invalid usernames, counts their occurrences, sorts them
# from highest to lowest, and saves the result into invalid_user.txt.

input_file="auth.log"
output_file="invalid_user.txt"

# Check if the input log file exists.
if [[ ! -f "$input_file" ]]
then
  echo "$input_file does not exist."
  exit 1
fi

# Extract invalid users, count occurrences, sort by highest count,
# and save the result to the output file.
grep 'Invalid user' "$input_file" | awk '{print $8}' | sort | uniq -c | sort -nr > "$output_file"

# Check if the command succeeded.
if [[ "${?}" -ne 0 ]]
then
  echo "Failed to generate $output_file."
  exit 1
fi

echo "Invalid user report was created successfully: $output_file"
head "$output_file"
