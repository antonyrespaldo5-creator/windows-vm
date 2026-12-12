#!/bin/bash
set -e

echo "============================================"
echo "  Setting up Windows 11 Virtual PC"
echo "============================================"

# Step 1: Check and install Docker
if ! command -v docker &> /dev/null; then
  echo "[1/5] Docker not found. Installing..."
  sudo apt update -y
  sudo apt install -y docker.io
  sudo usermod -aG docker "$USER"
  echo "Docker installed. Re-launching with correct permissions..."
  exec newgrp docker <<< "$0"
  exit 0
fi
echo "[1/5] Docker is already installed."

# Step 2: Check virtualization support (dismissed - dockur auto-detects)
echo "[2/5] Downloading Windows 11 image (this takes 5-10 minutes)..."

# Step 3: Pull the Windows image (note: 'dockurr' has a double-r)
docker pull dockurr/windows

# Step 4: Stop and remove any old container
echo "[3/5] Cleaning up old containers..."
docker stop windows-vm 2>/dev/null || true
docker rm windows-vm 2>/dev/null || true

# Step 5: Run the Windows VM
echo "[4/5] Starting Windows 11 Virtual PC..."
docker run -d \
  --name windows-vm \
  -p 8006:8006 \
  -p 3389:3389 \
  -e VERSION="10" \
  --cap-add NET_ADMIN \
  dockurr/windows

echo "[5/5] Done!"

echo "============================================"
echo "  HOW TO ACCESS IT:"
echo "   1. Open the 'PORTS' tab in your Codespace."
echo "   2. Find port 8006 and click the web / 'Open in Browser' icon."
echo "   3. Click 'Connect' on the noVNC screen."
echo ""
echo "  To watch installation progress:"
echo "   docker logs windows-vm -f"
echo "============================================"
