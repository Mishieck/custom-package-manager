#!/usr/bin/env bash

if ! is_installed unzip; then
  echo "Installing unzip..."
  sudo apt update && sudo apt install unzip
fi

curl -fsSL https://bun.sh/install | bash
