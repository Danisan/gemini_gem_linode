#!/bin/bash
set -e

echo "Backing up /etc/apt/sources.list to /etc/apt/sources.list.bak..."
cp /etc/apt/sources.list /etc/apt/sources.list.bak

echo "Writing new sources.list for Debian 9 (stretch) archive..."
bash -c 'cat > /etc/apt/sources.list <<EOF
deb http://archive.debian.org/debian/ stretch main
deb-src http://archive.debian.org/debian/ stretch main

deb http://archive.debian.org/debian-security/ stretch/updates main
deb-src http://archive.debian.org/debian-security/ stretch/updates main

deb http://archive.debian.org/debian/ stretch-updates main
deb-src http://archive.debian.org/debian/ stretch-updates main
EOF'

echo "Updating package list from the new archive repositories..."
apt-get update

echo "Done. You can now run 'apt-get upgrade' and 'apt-get full-upgrade'."
