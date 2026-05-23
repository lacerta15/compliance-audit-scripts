#!/bin/bash
# CIS RHEL 9 Benchmark — basic checks
PASS=0; FAIL=0; WARN=0

check() {
    local desc="$1"; local cmd="$2"; local expected="$3"
    result=$(eval "$cmd" 2>/dev/null)
    if echo "$result" | grep -q "$expected"; then
        echo "[PASS] $desc"; ((PASS++))
    else
        echo "[FAIL] $desc (got: $result)"; ((FAIL++))
    fi
}

echo "=== CIS RHEL 9 Audit ==="

# 1. Filesystem
check "Separate /tmp partition" "mount | grep ' /tmp '" "tmpfs\|/tmp"
check "nodev on /tmp" "mount | grep '/tmp'" "nodev"
check "nosuid on /tmp" "mount | grep '/tmp'" "nosuid"

# 2. Services
check "SSH MaxAuthTries <= 4" "grep MaxAuthTries /etc/ssh/sshd_config" "^MaxAuthTries [1-4]$"
check "SSH PermitRootLogin no" "grep PermitRootLogin /etc/ssh/sshd_config" "no"
check "Firewalld running" "systemctl is-active firewalld" "active"

# 3. Updates
check "DNF auto-update enabled" "systemctl is-enabled dnf-automatic" "enabled"

# 4. Logging
check "rsyslog running" "systemctl is-active rsyslog" "active"
check "auditd running" "systemctl is-active auditd" "active"

echo ""
echo "=== RESULTS: PASS=$PASS FAIL=$FAIL WARN=$WARN ==="
