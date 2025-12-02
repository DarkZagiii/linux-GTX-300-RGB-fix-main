#!/bin/bash

# ==========================================
# Linux RGB Keyboard Fix (GTX300 / K616 etc)
# ==========================================
# Masalah: Lampu mati di Linux atau mati saat NumLock ditekan.
# Solusi: Memaksa nilai 'brightness' menjadi 1 pada interface Scroll Lock.

echo "🔍 Memindai keyboard dengan fitur LED Scroll Lock..."

found=0

# Loop mencari semua device yang memiliki 'scrolllock' di namanya
for led in /sys/class/leds/*scrolllock/brightness; do
    if [ -e "$led" ]; then
        echo "✅ Ditemukan target: $led"
        echo "💡 Menyalakan lampu..."
        
        # Menggunakan tee untuk menulis ke file sistem dengan hak akses sudo
        echo 1 | sudo tee "$led" > /dev/null
        
        found=1
    fi
done

if [ $found -eq 0 ]; then
    echo "❌ Tidak ditemukan keyboard yang kompatibel atau device belum terdeteksi."
else
    echo "✨ Selesai! Lampu keyboard seharusnya sudah menyala."
fi