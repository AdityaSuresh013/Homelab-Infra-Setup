#!/bin/bash

# ================= Config =================
FOLDER_TO_ENCRYPT="~/Docker/"                           # Folder path
BACKUP_NAME="backup_$(date +%Y%m%d%H%M%S).tar.gz.gpg"   # Backup name with timestamp
ENCRYPTION_PASS="passwd"                                # Password for gpg encryption
REMOTE_DRIVE="gdrive:"                                  # Remote name defined in rclone config
# ==========================================

# Step 1: Compress the folder
echo "Compressing the folder..."
tar --exclude='*/venv' -czvf /tmp/${BACKUP_NAME%.gpg} $FOLDER_TO_ENCRYPT

# Step 2: Encrypt the compressed file
echo "Encrypting the backup file..."
gpg --batch --yes --passphrase "$ENCRYPTION_PASS" -c /tmp/${BACKUP_NAME%.gpg}

# Step 3: Upload the encrypted file to Google Drive
echo "Uploading the encrypted file to Google Drive..."
rclone copy /tmp/${BACKUP_NAME} "$REMOTE_DRIVE" --progress

# Step 4: Cleanup temporary files
echo "Cleaning up temporary files..."
rm -f /tmp/${BACKUP_NAME%.gpg} /tmp/$BACKUP_NAME

echo "Backup and encryption completed successfully!"
