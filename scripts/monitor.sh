#!/bin/bash
echo "=== MONITOREO MINERA DEL NORTE - $(date) ==="
echo "Uso de CPU:"
top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1
echo "Memoria libre:"
free -h | grep Mem | awk '{print $7}'
echo "Estado RAID:"
cat /proc/mdstat | grep -E "md0|UU"
echo "Contenedores activos:"
docker ps --format "table {{.Names}}\t{{.Status}}"
echo "Últimas 5 líneas del log de autenticación:"
sudo tail -5 /var/log/auth.log | grep -E "Failed|Accepted"

