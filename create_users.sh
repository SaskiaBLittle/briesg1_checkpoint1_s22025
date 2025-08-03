#!/bin/bash

input_file="/home/briesg/checkpoint1-files/users.csv"

tail -n +2 "$input_file" | while IFS=',' read -r username group shell; do
  # Create the group if it doesn't exist
  if ! getent group "$group" > /dev/null; then
    echo "Creating group $group"
    sudo groupadd "$group"
  fi

  if id "$username" &> /dev/null; then
    # User exists; update their shell
    echo "User $username exists. Updating shell to $shell"
    sudo usermod -s "$shell" "$username"
  else
    # User does not exist; create them
    echo "Creating user $username with group $group and shell $shell"
    sudo useradd -m -d /home/"$username" -s "$shell" -g "$group" "$username"
  fi

# Ensure home directory exists, has correct ownership and permissions
  home_dir="/home/$username"

  # Create home directory if missing (rare if useradd -m worked)
  if [ ! -d "$home_dir" ]; then
    echo "Creating home directory for $username"
    sudo mkdir -p "$home_dir"
  fi

  # Correct ownership: user and group own the home directory
  echo "Setting ownership to $username:$group for $home_dir"
  sudo chown "$username:$group" "$home_dir"

  # Set permissions to 700 (rwx------)
  echo "Setting permissions 700 for $home_dir"
  sudo chmod 700 "$home_dir"
done
