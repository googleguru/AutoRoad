#!/bin/bash
# ============================================================
#  install_openroad_wsl.sh
#  Installs OpenROAD pre-built binary on Ubuntu 24.04 in WSL
# ============================================================
set -e

echo "============================================"
echo "  OpenROAD Installer for Ubuntu 24.04 (WSL)"
echo "============================================"

INSTALL_DIR="$HOME/OpenROAD-bin"
BIN_LINK="/usr/local/bin/openroad"

# ── Try method 1: direct .deb from OpenROAD nightly ──────────
echo ""
echo "[1/4] Downloading OpenROAD pre-built package..."

# Try the official OpenROAD release .deb for ubuntu 24
DEB_URL="https://github.com/The-OpenROAD-Project/OpenROAD/releases/download/v3.0/openroad_3.0_ubuntu24.04_amd64.deb"

if curl --output /dev/null --silent --head --fail "$DEB_URL"; then
    echo "  ✓ Found pre-built .deb for Ubuntu 24.04"
    curl -L -o /tmp/openroad.deb "$DEB_URL"
    echo "[2/4] Installing .deb package..."
    sudo apt-get install -y /tmp/openroad.deb
    rm -f /tmp/openroad.deb
else
    echo "  ℹ  Pre-built .deb not found, trying apt repository method..."

    # ── Method 2: OpenROAD apt repo (if available) ────────────
    echo "[2/4] Adding OpenROAD apt repository..."
    sudo apt-get update -qq
    sudo apt-get install -y -qq curl gnupg lsb-release

    # Try Precision-Innovations hosted binaries (Ubuntu 22.04 built, compatible via libc)
    FALLBACK_URL="https://github.com/Precision-Innovations/OpenROAD/releases/download/2.0-18-g7df3cc05a/openroad_2.0-18-g7df3cc05a_ubuntu22.04_amd64.deb"
    echo "  → Downloading Ubuntu 22.04 build (runs on 24.04 via compatibility)..."
    curl -L -o /tmp/openroad.deb "$FALLBACK_URL" || {
        echo "❌ Could not download OpenROAD binary. Check internet connection in WSL."
        echo "   You can manually install from: https://github.com/The-OpenROAD-Project/OpenROAD/releases"
        exit 1
    }

    echo "[2/4] Installing dependencies for Ubuntu 22.04 binary..."
    sudo apt-get install -y -qq \
        libtcl8.6 libgomp1 libpython3.10 \
        libc6 libstdc++6 libgcc-s1 \
        libspdlog-dev || true

    sudo apt-get install -y /tmp/openroad.deb || {
        echo "  → Trying dpkg with --force-depends..."
        sudo dpkg -i --force-depends /tmp/openroad.deb || true
        sudo apt-get install -f -y || true
    }
    rm -f /tmp/openroad.deb
fi

echo "[3/4] Verifying installation..."
if command -v openroad &> /dev/null; then
    echo "  ✅ openroad installed at: $(which openroad)"
    openroad -version 2>&1 | head -2
else
    echo "  ❌ openroad command not found after install."
    exit 1
fi

echo ""
echo "[4/4] Checking X display for GUI..."
export DISPLAY=:0
if xset q &>/dev/null; then
    echo "  ✅ X server is reachable — GUI should work."
else
    echo "  ⚠️  X server not found at DISPLAY=:0."
    echo "     Please start VcXsrv or GWSL on Windows before running the flow."
fi

echo ""
echo "============================================"
echo "  ✅ OpenROAD installation complete!"
echo "  Run the flow with:"
echo "     bash designs/gcd/setup_and_run.sh"
echo "============================================"
