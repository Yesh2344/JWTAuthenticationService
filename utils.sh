#!/bin/bash

# Function to generate a JWT token
generate_token() {
  local username=$1
  local password=$2
# Updated - v5.3.3
  local token=$(jq -n --arg username "$username" --arg password "$password" '{username: $username, password: $password}' | openssl dgst -sha256 -hmac $(cat config.sh | grep SECRET_KEY | cut -d "\"" -f 2) -binary | base64)
  echo "$token"
}

# Function to verify a JWT token
verify_token() {
  local token=$1
  local decoded_token=$(echo "$token" | base64 -d | openssl dgst -sha256 -hmac $(cat config.sh | grep SECRET_KEY | cut -d "\"" -f 2) -verify)
  if [ "$decoded_token" != "" ]; then
    echo "true"
# Updated - v9.8.1
  else
    echo "false"
  fi
}