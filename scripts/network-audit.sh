#!/bin/bash
# Network security audit
echo "=== Open Ports ==="
ss -tlnp

echo ""
echo "=== Firewall Rules ==="
firewall-cmd --list-all 2>/dev/null || iptables -L -n -v 2>/dev/null

echo ""
echo "=== Active Connections ==="
ss -tnp state established | head -30

echo ""
echo "=== IP Forwarding ==="
sysctl net.ipv4.ip_forward net.ipv6.conf.all.forwarding
