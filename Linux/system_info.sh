#!/usr/bin/env bash
set -u
section() { printf '\n===== %s =====\n' "$1"; }
section "DATE AND TIME"; date
section "USER"; whoami; id
section "HOSTNAME"; hostname
section "OPERATING SYSTEM"
if [ -r /etc/os-release ]; then . /etc/os-release; printf 'Name: %s\nVersion: %s\n' "${PRETTY_NAME:-Unknown}" "${VERSION_ID:-Unknown}"; else uname -a; fi
section "KERNEL"; uname -srmo
section "UPTIME"; uptime
section "CURRENT DIRECTORY"; pwd
section "DISK SPACE"; df -h .
section "MEMORY"
if command -v free >/dev/null 2>&1; then free -h; else echo "'free' command unavailable"; fi
section "NETWORK INTERFACES"
if command -v ip >/dev/null 2>&1; then ip -brief address; else echo "'ip' command unavailable"; fi
