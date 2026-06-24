#!/bin/bash

# Rastgele veri havuzları
ips=("172.19.0.1" "192.168.1.45" "10.0.0.5" "185.22.45.12" "192.168.1.100" "88.241.12.90")
statuses=("kritik" "uyari" "basarili" "kritik")
messages=(
  "Multiple failed login attempts detected"
  "Nmap port scan detected"
  "Admin login successful"
  "Brute force attack pattern recognized"
  "SQL Injection payload blocked"
  "Unauthorized SSH access attempt"
)
ports=(5044 443 80 22 8080 3306)

echo "🛡️ SOC Canlı Log Simülatörü Başlatılıyor..."
echo "Durdurmak için Ctrl+C tuşlarına basabilirsin."
echo "--------------------------------------------------"

while true; do
  # Havuzlardan rastgele seçim yapma
  rand_ip=${ips[$RANDOM % ${#ips[@]}]}
  rand_status=${statuses[$RANDOM % ${#statuses[@]}]}
  rand_msg=${messages[$RANDOM % ${#messages[@]}]}
  rand_port=${ports[$RANDOM % ${#ports[@]}]}

  # Logstash'e HTTP POST isteği gönderme
  curl -s -X POST http://localhost:5044 \
    -H "Content-Type: application/json" \
    -d "{\"message\": \"$rand_msg\", \"status\": \"$rand_status\", \"host\": {\"ip\": \"$rand_ip\"}, \"http\": {\"method\": \"POST\"}, \"url\": {\"port\": $rand_port}}"

  echo "[$(date +%T)] Veri Gönderildi -> IP: $rand_ip | Durum: $rand_status | Port: $rand_port"
  
  # 5 saniye bekle
  sleep 5
done
