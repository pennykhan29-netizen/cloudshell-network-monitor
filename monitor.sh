#!/bin/bash

timestamp=$(date +"%Y%m%d_%H%M%S")
logPath="$HOME/cloudshell-network-monitor/logs/alerts_$timestamp.log"
mkdir -p "$(dirname "$logPath")"

log() {
    echo "[$(date +"%Y-%m-%d %H:%M:%S")] $1" | tee -a "$logPath"
}

log "=== NETWORK MONITOR STARTED ==="

# Check /etc/hosts for blocked domains
while read -r domain; do
    grep -q "$domain" /etc/hosts || {
        log "ALERT: Domain $domain was unblocked"
        bash send_alert.sh "Domain Unblocked" "Domain $domain removed from /etc/hosts"
    }
done < rules/domains.txt

# Check iptables for blocked IPs
while read -r ip; do
    sudo iptables -L OUTPUT -n | grep -q "$ip" || {
        log "ALERT: IP $ip no longer blocked"
        bash send_alert.sh "IP Block Removed" "IP $ip missing from iptables"
    }
done < rules/ips.txt

log "=== MONITOR COMPLETE ==="
