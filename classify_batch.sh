#!/bin/bash

# Prompt user for number of records
echo "Enter the number of records: "
read records

# Check if input is a valid number
if ! [[ "$records" =~ ^[0-9]+$ ]]; then
    echo "Error: Please enter a valid number."
    exit 1
fi

# Evaluate dataset size
if [ $records -gt 1000000 ]; then
    echo "This is a large dataset for big data processing."
elif [ $records -ge 50000 ] && [ $records -le 1000000 ]; then
    echo "This is a medium dataset suitable for single-machine analytics."
else
    echo "This is a small dataset for prototyping."
fi
