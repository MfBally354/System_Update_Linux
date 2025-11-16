#!/bin/bash
# === supdate.sh PRO Edition ===
# Script otomatis untuk update sistem Linux
# Dibuat oleh Iqbal 😎

# Load konfigurasi dari file terpisah
CONFIG_FILE="$HOME/.supdate_config"

if [ ! -f "$CONFIG_FILE" ]; then
    echo -e "\033[1;31m❌ File konfigurasi tidak ditemukan!\033[0m"
    echo -e "\033[1;33mSilakan buat file: $CONFIG_FILE\033[0m"
    echo -e "\033[1;33mContoh isi file:\033[0m"
    echo "BOT_TOKEN=\"your_telegram_bot_token_here\""
    echo "CHAT_ID=\"your_telegram_chat_id_here\""
    exit 1
fi

# Source konfigurasi
source "$CONFIG_FILE"

# Validasi konfigurasi
if [ -z "$BOT_TOKEN" ] || [ -z "$CHAT_ID" ]; then
    echo -e "\033[1;31m❌ BOT_TOKEN atau CHAT_ID belum diatur!\033[0m"
    exit 1
fi

LOGFILE="$HOME/supdate.log"
DATE_NOW=$(date '+%Y-%m-%d %H:%M:%S')

echo -e "\n\033[1;34m=== [$DATE_NOW] Memulai supdate.sh PRO Edition ===\033[0m" | tee -a "$LOGFILE"

# 1. Cek koneksi internet
echo "🔍 Mengecek koneksi internet..."
ping -c 1 google.com &> /dev/null

if [ $? -ne 0 ]; then
    echo -e "\033[1;31m❌ Tidak ada koneksi internet. Update dibatalkan.\033[0m" | tee -a "$LOGFILE"
    exit 1
fi

echo -e "\033[1;32m✅ Koneksi internet OK.\033[0m"

# 2. Jalankan update & upgrade
echo "🚀 Memulai update sistem..."
sudo apt update -y && sudo apt upgrade -y | tee -a "$LOGFILE"

# 3. Cek hasil update
if [ $? -eq 0 ]; then
    echo -e "\033[1;32m✅ Sistem berhasil diperbarui!\033[0m" | tee -a "$LOGFILE"
    STATUS="✅ BERHASIL"
else
    echo -e "\033[1;31m❌ Terjadi kesalahan saat update.\033[0m" | tee -a "$LOGFILE"
    STATUS="❌ GAGAL"
fi

# 4. Tampilkan waktu selesai
DATE_DONE=$(date '+%Y-%m-%d %H:%M:%S')
echo -e "\033[1;34m=== [$DATE_DONE] Selesai menjalankan supdate.sh PRO Edition ===\033[0m\n" | tee -a "$LOGFILE"

# 5. Kirim notifikasi ke Telegram
MESSAGE="$STATUS Sistem Linux update selesai
📅 Waktu: $DATE_DONE
🖥️  Server: $(hostname)
👤 User: $(whoami)"

curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
     -d chat_id="$CHAT_ID" \
     -d text="$MESSAGE" \
     -d parse_mode="HTML" > /dev/null

if [ $? -eq 0 ]; then
    echo -e "\033[1;32m📱 Notifikasi Telegram terkirim!\033[0m"
else
    echo -e "\033[1;33m⚠️  Gagal mengirim notifikasi Telegram\033[0m"
fi
