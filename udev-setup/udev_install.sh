#!/bin/sh
set -e

echo "Copying rule file (sudo)..."
sudo cp 50-atariplus.rules /etc/udev/rules.d/

echo "Reload rules (sudo)..."
sudo udevadm control --reload-rules
sudo udevadm trigger

