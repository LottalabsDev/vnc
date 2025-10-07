#!/usr/bin/env bash
set -e

echo "=== Updating system and installing dependencies ==="
apt update -y && apt install -y xfce4 xfce4-goodies xterm novnc websockify tigervnc-standalone-server firefox wget

echo "=== Setting up VNC password ==="
mkdir -p ~/.vnc
echo "123456" | vncpasswd -f > ~/.vnc/passwd
chmod 600 ~/.vnc/passwd

echo "=== Starting VNC server ==="
vncserver :1 -geometry 1366x768 -depth 24

echo "=== Starting noVNC web client ==="
mkdir -p /usr/share/novnc/utils/websockify
cd /usr/share/novnc

# Start websockify and serve noVNC
websockify --web . 6080 localhost:5901 &

echo "===================================================="
echo "✅ noVNC is now running!"
echo "Open this in your browser (replace URL if needed):"
echo "👉 https://<your-sandbox-url>/vnc.html?host=localhost&port=6080"
echo "===================================================="
echo "Username: (no login needed, open desktop)"
echo "VNC password: 123456"
echo "===================================================="

# Keep container alive
tail -f /dev/null
