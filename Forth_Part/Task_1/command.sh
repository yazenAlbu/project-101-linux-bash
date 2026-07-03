#!/bin/bash

# This script extracts the EC2 private IP address from info.json
# and replaces the placeholder ec2-private_ip inside terraform.tf.

info_file="info.json"
terraform_file="terraform.tf"
placeholder="ec2-private_ip"

# Extract the first PrivateIpAddress value from info.json.
ec2_private_ip=$(grep -m1 '"PrivateIpAddress"' "$info_file" | cut -d '"' -f4)

# Check if the private IP was found.
if [[ -z "$ec2_private_ip" ]]
then
  echo "Private IP address could not be found in $info_file."
  exit 1
fi

# Check if the placeholder exists before replacing it.
if grep -q "$placeholder" "$terraform_file"
then
  sed -i "s/${placeholder}/${ec2_private_ip}/g" "$terraform_file"
  echo "The placeholder was replaced successfully."
  echo "Private IP: $ec2_private_ip"
else
  echo "The placeholder $placeholder was not found in $terraform_file."
  echo "The file may already be updated."
fi

# Show the updated Kubernetes API URL line.
grep -n "$ec2_private_ip" "$terraform_file"
