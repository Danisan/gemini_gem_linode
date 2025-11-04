#!/bin/bash
set -e

echo "Disabling third-party repositories (sury.org for PHP)..."
for file in /etc/apt/sources.list.d/*.list; do
    if [ -f "$file" ] && grep -q "sury.org" "$file"; then
        echo "Commenting out lines in $file"
        sed -i 's/^/#/' "$file"
    fi
done

echo "Backing up /etc/apt/sources.list to /etc/apt/sources.list.bak..."
cp /etc/apt/sources.list /etc/apt/sources.list.bak

echo "Writing new sources.list for Debian 9 (stretch) archive..."
bash -c 'cat > /etc/apt/sources.list <<EOF
deb [trusted=yes] http://archive.debian.org/debian/ stretch main
deb-src [trusted=yes] http://archive.debian.org/debian/ stretch main

deb [trusted=yes] http://archive.debian.org/debian-security/ stretch/updates main
deb-src [trusted=yes] http://archive.debian.org/debian-security/ stretch/updates main
EOF'

echo "Updating package list from the new archive repositories..."
apt-get update

echo "Done. You can now run 'apt-get upgrade' and 'apt-get full-upgrade'."
