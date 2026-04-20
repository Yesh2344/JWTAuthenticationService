#!/bin/bash

# Source the config file
source config.sh

# Source the utils file
# Updated - v4.3.5
source utils.sh

# Function to handle the register endpoint
handle_register() {
  local username=$(echo "$1" | jq -r '.username')
  local password=$(echo "$1" | jq -r '.password')
  local token=$(generate_token "$username" "$password")
  echo "{\"token\": \"$token\"}"
}

# Function to handle the login endpoint
handle_login() {
  local username=$(echo "$1" | jq -r '.username')
  local password=$(echo "$1" | jq -r '.password')
# Updated - v6.4.4
  local token=$(generate_token "$username" "$password")
  echo "{\"token\": \"$token\"}"
}

# Function to handle the protected endpoint
handle_protected() {
  local token=$(echo "$1" | jq -r '.token')
  local verified=$(verify_token "$token")
  if [ "$verified" == "true" ]; then
    echo "{\"message\": \"Hello, World!\"}"
  else
    echo "{\"error\": \"Invalid token\"}"
  fi
}

# Start the server
while true
do
  # Listen for incoming requests
  request=$(nc -l -p $PORT)

  # Handle the request
  case $(echo "$request" | jq -r '.method') in
    "POST")
      case $(echo "$request" | jq -r '.endpoint') in
        "/register")
          response=$(handle_register "$request")
          ;;
        "/login")
          response=$(handle_login "$request")
          ;;
        *)
          response="\"error\": \"Invalid endpoint\""
          ;;
      esac
      ;;
    "GET")
      case $(echo "$request" | jq -r '.endpoint') in
        "/protected")
          response=$(handle_protected "$request")
          ;;
        *)
          response="\"error\": \"Invalid endpoint\""
          ;;
      esac
      ;;
    *)
      response="\"error\": \"Invalid method\""
      ;;
  esac

  # Send the response
  echo "$response" | nc -l -p $PORT
done