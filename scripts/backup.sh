#!/bin/bash
BACKUP_DIR="/mnt/backups"
DATE=$(date +%Y%m%d_%H%M%S)

# Respaldo de la base de datos
docker exec mineria_db pg_dump -U minero mineria_db > "$BACKUP_DIR/db_$DATE.sql"

# Respaldo de la página web
tar -czf "$BACKUP_DIR/web_$DATE.tar.gz" -C ~/proyecto_mineria/docker/web_content .

# Eliminar backups de más de 7 días
find "$BACKUP_DIR" -type f -mtime +7 -delete

echo "Backup completado en $DATE" >> /var/log/backup_mineria.log
