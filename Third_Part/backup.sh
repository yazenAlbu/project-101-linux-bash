#!/bin/bash

# This script creates a compressed backup of important system directories.
# It backs up /home/ec2-user/data, /etc, /boot, and /usr into /mnt/backup.
# The backup filename includes the hostname and current date-hour-minute.

# Check if the script is running with root privileges.
if [[ "${UID}" -ne 0 ]]
then
  echo "Please run this script with sudo or as root."
  exit 1
fi

# Define the directories that need to be backed up.
backup_files=(
  "/home/ec2-user/data"
  "/etc"
  "/boot"
  "/usr"
)

# Define the destination directory for backup files.
dest="/mnt/backup"

# Create the backup destination directory if it does not exist.
mkdir -p "${dest}"

# Create archive filename based on hostname and current date-hour-minute.
hostname=$(hostname)
timestamp=$(date +%Y%m%d-%H%M)
archive_file="${hostname}-${timestamp}.tgz"

# Print start status message.
echo "Starting backup..."
echo "Backup file: ${dest}/${archive_file}"
echo "Directories to backup:"
printf '%s\n' "${backup_files[@]}"

# Backup the files using tar.
tar -czpf "${dest}/${archive_file}" "${backup_files[@]}"

# Check if the tar command succeeded.
if [[ "${?}" -ne 0 ]]
then
  echo "Backup failed."
  exit 1
fi

# Print end status message.
echo "Backup completed successfully."

# Long listing of files in the backup destination to check file sizes.
ls -lh "${dest}"
