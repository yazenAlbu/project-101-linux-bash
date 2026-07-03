#!/bin/bash

input_file="event_history.csv"
output_file="result.txt"

grep '^paul,' "$input_file" | grep ',TerminateInstances,' | grep -Eo 'i-[0-9a-f]+' | awk '!seen[$0]++' > "$output_file"

echo "Deleted EC2 instance IDs by paul were saved to $output_file"
