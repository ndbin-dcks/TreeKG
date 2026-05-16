#!/bin/bash
# Setup script: Install Tailscale + TigerVNC viewer to connect to z840
# Run this script on Ubuntu/Debian Linux

set -e

echo "=== Cài đặt Tailscale ==="
curl -fsSL https://tailscale.com/install.sh | sh

echo ""
echo "=== Cài đặt TigerVNC Viewer ==="
sudo apt-get update -qq
sudo apt-get install -y tigervnc-viewer

echo ""
echo "=== Khởi động Tailscale ==="
sudo tailscale up
# Sau khi chạy lệnh trên, mở link xác thực hiện ra trong trình duyệt

echo ""
echo "=== Thông tin kết nối ==="
echo "Sau khi xác thực Tailscale, kiểm tra IP của z840:"
echo "  tailscale status"
echo ""
echo "Kết nối VNC đến z840:"
echo "  vncviewer <IP-cua-z840>:5900"
echo ""
echo "Nếu z840 dùng cổng khác (ví dụ 5901):"
echo "  vncviewer <IP-cua-z840>:5901"
