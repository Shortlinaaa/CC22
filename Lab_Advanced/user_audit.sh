#!/bin/bash

# Check if an argument is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <username>"
    exit 1
fi

TARGET_USER="$1"

# Check if user exists in /etc/passwd
if id "$TARGET_USER" &>/dev/null; then
    echo "User found:"
    # Extract UID, Home Directory, and Default Shell
    UID_VAL=$(id -u "$TARGET_USER")
    HOME_DIR=$(getent passwd "$TARGET_USER" | cut -d: -f6)
    DEF_SHELL=$(getent passwd "$TARGET_USER" | cut -d: -f7)
    
    echo "UID: $UID_VAL"
    echo "Home Directory: $HOME_DIR"
    echo "Default Shell: $DEF_SHELL"
else
    echo "User $TARGET_USER does not exist."
fi
