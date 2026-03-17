#!/bin/bash
set -e
echo "[1/4] Adding deadsnakes PPA for libpython3.10..."
sudo add-apt-repository -y ppa:deadsnakes/ppa

echo "[2/4] Updating apt and installing libpython3.10..."
sudo apt-get update -qq
sudo apt-get install -y libpython3.10

echo "[3/4] Installing libyaml-cpp and creating compatibility symlink..."
sudo apt-get install -y libyaml-cpp-dev
# Try to create the 0.7 symlink if 0.8 exists
YAML_LIB=$(find /usr/lib/x86_64-linux-gnu/ -name "libyaml-cpp.so.*" | sort | tail -1)
if [ -n "$YAML_LIB" ]; then
    sudo ln -sf "$YAML_LIB" /usr/lib/x86_64-linux-gnu/libyaml-cpp.so.0.7 || true
fi
sudo ldconfig

echo "[4/4] Installing OpenROAD .deb..."
sudo dpkg -i /tmp/openroad.deb || true
sudo apt-get install -f -y

echo ""
echo "=== Verifying ==="
openroad -version && echo "✅ OpenROAD installed successfully!" || echo "❌ Still not found"
