#!/bin/bash

while true
do
    clear

    echo "================================"
    echo "       HASH GENERATOR"
    echo "================================"

    echo "1. MD5"
    echo "2. SHA-1"
    echo "3. SHA-256"
    echo "4. SHA-512"
    echo "5. Exit"

    echo "================================"

    read -p "Enter your choice: " choice

    if [ "$choice" -eq 5 ]; then
        echo "Thank you!"
        break
    fi

    read -p "Enter your text: " input

    case $choice in
        1)
            hash=$(printf '%s' "$input" | md5sum)
            ;;
        2)
            hash=$(printf '%s' "$input" | sha1sum)
            ;;
        3)
            hash=$(printf '%s' "$input" | sha256sum)
            ;;
        4)
            hash=$(printf '%s' "$input" | sha512sum)
            ;;
        *)
            echo "Invalid choice!"
            read -p "Press Enter to continue..."
            continue
            ;;
    esac

    echo ""
    echo "Generated Hash:"
    echo "$hash" | awk '{print $1}'

    read -p "Press Enter to continue..."
done
