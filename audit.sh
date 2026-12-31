#!/bin/bash
echo "== Login users =="; grep -E 'sh$' /etc/passwd | cut -d: -f1
echo "== Root-level accounts =="; awk -F: '$3==0{print $1}' /etc/passwd
echo "== Open ports =="; ss -tuln
echo "== Firewall =="; ufw status
echo "== World-writable files =="; find /home -type f -perm -o+w
echo "== Pending updates =="; apt list --upgradable 2>/dev/null