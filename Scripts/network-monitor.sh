#!/bin/bash

# ==================== Config ====================
ROUTER_IP="192.168.1.1"                                     # Router IP address
INTERNET_IP="1.1.1.1"                                       # Public DNS server address
LOGFILE="/tmp/network-monitor.log"                          # Log path
FAIL_COUNT_FILE="/tmp/network_fail_count"                   # Fail counter path
MAX_FAILS=60                                                # 60 minutes
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
# ================================================

# Initialize counter
[ ! -f "$FAIL_COUNT_FILE" ] && echo 0 > "$FAIL_COUNT_FILE"
FAIL_COUNT=$(cat "$FAIL_COUNT_FILE")

# Ping both
ping -c 1 -W 2 "$ROUTER_IP" > /dev/null 2>&1
ROUTER_OK=$?

ping -c 1 -W 2 "$INTERNET_IP" > /dev/null 2>&1
INTERNET_OK=$?

# Logic
if [ $ROUTER_OK -ne 0 ] && [ $INTERNET_OK -ne 0 ]; then
    ((FAIL_COUNT++))
    echo "$FAIL_COUNT" > "$FAIL_COUNT_FILE"

    if [ "$FAIL_COUNT" -ge "$MAX_FAILS" ]; then
        echo "[$TIMESTAMP] All pings failed for $FAIL_COUNT minutes. Restarting NetworkManager..." >> "$LOGFILE"
        sudo systemctl restart NetworkManager
        echo 0 > "$FAIL_COUNT_FILE"
    fi
else
    echo 0 > "$FAIL_COUNT_FILE"
fi
