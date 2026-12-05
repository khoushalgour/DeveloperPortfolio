
#!/usr/bin/env bash
set -u

echo "===== SYSTEM MONITOR ====="
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Host: $(hostname)"

echo
echo "Uptime:"
if command -v uptime >/dev/null 2>&1; then
    uptime
else
    echo "Uptime command not available in Git Bash"
fi

echo
echo "Disk usage:"
df -h

echo
echo "Memory:"
if command -v free >/dev/null 2>&1; then
    free -h
else
    echo "Memory command not available in Git Bash"
fi

echo
echo "Top processes:"
ps aux | head -n 10
