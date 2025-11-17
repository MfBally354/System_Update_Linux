# 🚀 supdate.sh PRO Edition

Script bash otomatis untuk update sistem Linux dengan notifikasi Telegram yang keren!

## ✨ Fitur

- ✅ Update & upgrade sistem otomatis
- 🔍 Pengecekan koneksi internet
- 📝 Logging otomatis ke file
- 📱 Notifikasi Telegram setelah selesai
- 🎨 Tampilan colorful di terminal
- 🔒 **Keamanan**: API key tersimpan di file terpisah (tidak di-commit)

## 📋 Requirements

- Linux (Ubuntu/Debian based)
- `curl` untuk notifikasi Telegram
- Sudo privileges untuk update sistem
- Telegram Bot Token

## 🔧 Instalasi

### 1. Clone repository
```bash
git clone https://github.com/username/supdate.git
cd supdate
```

### 2. Setup konfigurasi
```bash
# Copy template konfigurasi
cp .supdate_config.example ~/.supdate_config

# Edit file konfigurasi dengan API key kamu
nano ~/.supdate_config
```

Isi file `~/.supdate_config` dengan:
```bash
BOT_TOKEN="123456789:ABCdefGHIjklMNOpqrsTUVwxyz"
CHAT_ID="123456789"
```

### 3. Berikan permission execute
```bash
chmod +x supdate.sh
```

### 4. (Opsional) Buat alias di `.bashrc`
```bash
echo "alias supdate='~/supdate.sh'" >> ~/.bashrc
source ~/.bashrc
```

## 🎯 Cara Pakai

```bash
# Jalankan script
./supdate.sh

# Atau kalau sudah buat alias:
supdate
```

## 📱 Cara Mendapatkan Telegram Bot Token

1. Buka [@BotFather](https://t.me/BotFather) di Telegram
2. Kirim command `/newbot`
3. Ikuti instruksi untuk membuat bot baru
4. Copy token yang diberikan

## 🆔 Cara Mendapatkan Chat ID

1. Buka [@userinfobot](https://t.me/userinfobot) di Telegram
2. Start bot, salin, dan dapatkan Chat ID kamu

## 📊 Log File

Semua aktivitas update tersimpan di: `~/supdate.log`

```bash
# Lihat log terakhir
tail -n 50 ~/supdate.log
```

## ⚠️ Keamanan

- **JANGAN** commit file `~/.supdate_config` ke GitHub
- File ini sudah ada di `.gitignore`
- Simpan API token kamu dengan aman

## 🤝 Kontribusi

Pull requests are welcome! Silakan fork repository ini dan kirim PR kamu.

## 📝 Lisensi

MIT License

---

Dibuat dengan ❤️ oleh Iqbal
