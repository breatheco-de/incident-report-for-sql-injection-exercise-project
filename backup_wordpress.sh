#!/bin/bash

# Configuración
WP_DIR="/var/www/html/wordpress"
BACKUP_DIR="/home/debian/backups"
DB_NAME="wordpress"  # Cambia esto si tu DB tiene otro nombre
DATE=$(date +%Y-%m-%d_%H%M%S)
FINAL_BACKUP_NAME="full_backup_$DATE.tar.gz"

# 1. Crear carpetas de destino
mkdir -p $BACKUP_DIR

echo "--- Iniciando Copia de Seguridad ($DATE) ---"

# 2. Copia de seguridad de los ARCHIVOS
echo "Copiando archivos de WordPress..."
tar -czf $BACKUP_DIR/files_backup_$DATE.tar.gz -C $WP_DIR .

# 3. Copia de seguridad de la BASE DE DATOS
echo "Exportando base de datos..."
# Nota: Si no usas root, añade --user=tu_usuario --password=tu_pass
sudo mysqldump $DB_NAME > $BACKUP_DIR/db_backup_$DATE.sql

# 4. Generar archivo COMPRIMIDO único
echo "Generando paquete final comprimido..."
tar -czf $BACKUP_DIR/$FINAL_BACKUP_NAME -C $BACKUP_DIR files_backup_$DATE.tar.gz db_backup_$DATE.sql

# 5. Limpieza (borrar archivos temporales individuales, dejar solo el comprimido)
rm $BACKUP_DIR/files_backup_$DATE.tar.gz $BACKUP_DIR/db_backup_$DATE.sql

echo "¡Backup completado con éxito en: $BACKUP_DIR/$FINAL_BACKUP_NAME!"
echo "-------------------------------------------"
