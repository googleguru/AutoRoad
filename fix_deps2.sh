#!/bin/bash
set -e

echo "[1/3] Installing available dependencies from Ubuntu 24.04..."
sudo apt-get install -y libgomp1 libqt5charts5 libqt5core5a libqt5gui5 libqt5widgets5 libtcl8.6 tcl-tclreadline

echo "[2/3] Downloading & installing libyaml-cpp0.7 from Ubuntu 22.04..."
curl -L -o /tmp/libyaml-cpp0.7.deb "http://archive.ubuntu.com/ubuntu/pool/main/y/yaml-cpp/libyaml-cpp0.7_0.7.0+dfsg-8build1_amd64.deb"
sudo dpkg -i /tmp/libyaml-cpp0.7.deb || true

echo "[3/3] Installing OpenROAD..."
sudo dpkg -i /tmp/openroad.deb
sudo apt-get install -f -y

echo ""
echo "=== Verifying ==="
openroad -version && echo "✅ OpenROAD installed successfully!" || echo "❌ Still not found"
