# Linux GTX300 / K616 RGB Keyboard Fix

Script sederhana untuk mengatasi masalah lampu RGB yang tidak menyala pada keyboard model **GTX300**, **Leaven K616**, dan keyboard *mechanical-feel* sejenis di sistem operasi Linux (Arch, Ubuntu, Fedora, dll).

## 🛑 Masalah
Keyboard model ini memiliki karakteristik unik yang sering bermasalah di Linux:
1. **Lampu Mati:** Menggunakan tombol *Scroll Lock* sebagai saklar lampu, namun Linux seringkali tidak mengaktifkan sinyal ini secara default (terutama di Wayland).
2. **Bug NumLock:** Saat tombol `NumLock` ditekan, kernel Linux mengirim sinyal reset yang menyebabkan lampu RGB ikut mati.
3. **ID Berubah:** ID Device keyboard di `/sys/class/leds/` sering berubah (misal: dari `input10` menjadi `input11`) setiap kali komputer direstart atau USB dicabut.

## 🛠️ Solusi
Script ini bekerja dengan cara:
- Memindai direktori `/sys/class/leds/` secara otomatis.
- Mencari semua device yang memiliki atribut `scrolllock`.
- Memaksa (force) nilai `brightness` menjadi `1` (ON) melalui akses langsung ke hardware (sysfs).

## 🚀 Cara Penggunaan

### 1. Clone Repository
Clone repository ini.
```bash
https://github.com/DarkZagiii/linux-GTX-300-RGB-fix-main.git
```

### 2. Beri Izin Eksekusi
Buka terminal di folder tempat script berada, lalu jalankan:
```bash
chmod +x fix_RGB.sh
```

3. Jalankan Script
Jalankan script dengan perintah berikut:

```Bash
./fix_RGB.sh
```
Catatan: Anda akan diminta memasukkan password root/sudo karena script ini perlu memodifikasi file sistem hardware.

## ⚡ Solusi Lampu Mati Saat NumLock Dan CAPSLOCK
Jika lampu keyboard Anda mati setiap kali menekan tombol NumLock, ini adalah perilaku hardware keyboard tersebut. Solusi paling praktis adalah membuat Shortcut Keyboard.

Simpan script ini di lokasi aman, misal: /home/user/fix_rgb.sh.

Buka pengaturan Shortcut di distro Anda (KDE/GNOME/Hyprland).

Buat shortcut baru (misal: F12 atau Ctrl+Space).

Isi perintahnya dengan path lengkap script, contoh:

```Bash
sudo /home/user/fix_RGB.sh
```
(Tips: Konfigurasi sudoers mungkin diperlukan agar bisa dijalankan tanpa password).

🐧 Kompatibilitas
Script ini diuji dan bekerja pada 
/ CachyOS / Garuda os 
dan macbook
Wayland(KDE plasma)

🤝 Kontribusi
Jika Anda menemukan keyboard model lain yang memiliki masalah serupa dan berhasil diperbaiki dengan script ini, silakan buat Issue atau Pull Request untuk menambahkan daftar kompatibilitas.

## Disclaimer:
 Script ini aman digunakan karena hanya mengubah status LED. Penulis tidak bertanggung jawab atas kerusakan hardware akibat penggunaan yang tidak wajar.# linux-GTX-300-RGB-fix
# linux-GTX-300-RGB-fix
