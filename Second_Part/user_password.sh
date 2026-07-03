#!/bin/bash

# This script creates a new user on the local system.
# It accepts the username and comment as parameters.
# Example:
# sudo ./user_password.sh john "John Smith"

# Make sure the script is being executed with superuser privileges.
if [[ "${UID}" -ne 0 ]]
then
  echo "Please run this script with sudo or as root."
  exit 1
fi

# Make sure the user provided at least two parameters.
if [[ "${#}" -lt 2 ]]
then
  echo "Usage: sudo $0 USERNAME COMMENT"
  echo "Example: sudo $0 john \"John Smith\""
  exit 1
fi

# Get the username from the first parameter.
username="${1}"

# Get the real name/comment from the second parameter and anything after it.
comment="${*:2}"

# Generate a random password.
password=$(date +%s%N | sha256sum | head -c 16)

# Create the user account with a home directory and comment.
useradd -m -c "${comment}" "${username}"

# Check to see if the useradd command succeeded.
if [[ "${?}" -ne 0 ]]
then
  echo "The account could not be created."
  exit 1
fi

# Set the password for the user.
echo "${username}:${password}" | chpasswd

# Check to see if the password command succeeded.
if [[ "${?}" -ne 0 ]]
then
  echo "The password could not be set."
  exit 1
fi

# Force password change on first login.
chage -d 0 "${username}"

# Display the username, password, and the host where the user was created.
echo
echo "Username: ${username}"
echo "Password: ${password}"
echo "Host: $(hostname)"
echo
echo "The user must change the password at first login."
