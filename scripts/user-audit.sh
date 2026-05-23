#!/bin/bash
# Audit user accounts and sudo access
echo "=== Users with UID 0 ==="
awk -F: '$3 == 0 {print $1}' /etc/passwd

echo ""
echo "=== Users with empty passwords ==="
awk -F: '$2 == "" {print $1}' /etc/shadow 2>/dev/null || echo "(requires root)"

echo ""
echo "=== Sudo permissions ==="
grep -v "^#" /etc/sudoers /etc/sudoers.d/* 2>/dev/null | grep -v "^$"

echo ""
echo "=== Recently modified accounts (last 30 days) ==="
find /etc/passwd /etc/shadow /etc/group -newer /tmp -mtime -30 -ls 2>/dev/null
