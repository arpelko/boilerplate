#!/usr/bin/env bash
set -euo pipefail

echo "----------------------------------------------"
echo " Docker Engine Installation Script for Ubuntu"
echo "----------------------------------------------"

# Step 1: Uninstall old versions
echo "[1/4] Removing old Docker and conflicting packages..."
for pkg in docker.io docker-doc docker-compose docker-compose-v2 podman-docker containerd runc; do
    if dpkg -l | grep -q "$pkg"; then
        echo "Removing $pkg..."
        sudo apt-get remove -y "$pkg"
    else
        echo "$pkg not installed; skipping."
    fi
done

echo "Old packages removed (if any)."

# Step 2: Add Docker's official GPG key and repository
echo "[2/4] Adding Docker’s official GPG key and repository..."
sudo apt-get update -y
sudo apt-get install -y ca-certificates curl gnupg
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

# Determine Ubuntu codename
source /etc/os-release
UBUNTU_CODENAME_VALUE="${UBUNTU_CODENAME:-$VERSION_CODENAME}"

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  ${UBUNTU_CODENAME_VALUE} stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt-get update -y

# Step 3: Install Docker Engine
echo "[3/4] Installing Docker Engine, CLI, Buildx, and Compose..."
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Step 4: Verify Docker installation
echo "[4/4] Verifying Docker installation..."
sudo docker run --rm hello-world

echo "----------------------------------------------"
echo " Docker installation completed successfully ✅"
echo "----------------------------------------------"
