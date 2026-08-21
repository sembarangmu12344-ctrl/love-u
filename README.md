# 💕 Website Video Romantis - Setup Guide

## 🚀 Cara Setup Video Otomatis:

### **Opsi 1: Letakkan Video di Folder `videos/`**
1. Buat folder `videos/` di direktori website (sudah ada)
2. Copy file video ke folder tersebut dengan nama:
   - `special-video.mp4` ⭐ (recommended)
   - `video-spesial.mp4`
   - `untuk-sayang.mp4` 
   - `my-video.mp4`
   - `love-video.mp4`

3. Video akan otomatis dimuat saat website dibuka!

### **Opsi 2: Ganti Path Video Langsung**
Edit file `index.html` di bagian:
```html
<source src="videos/special-video.mp4" type="video/mp4">
```
Ganti dengan path video Anda:
```html
<source src="path/ke/video/anda.mp4" type="video/mp4">
```

## 📁 **Struktur File:**
```
website/
├── index.html
├── styles.css  
├── script.js
├── videos/
│   └── special-video.mp4  ← Letakkan video di sini
└── README.md
```

## 🎥 **Format Video yang Didukung:**
- **MP4** (paling recommended untuk web)
- AVI 
- MOV
- WebM
- MKV

## 💡 **Tips Optimasi Video:**

### **Untuk Web Performance:**
- Resolusi: 720p atau 1080p
- Ukuran: < 50MB untuk loading cepat
- Format: MP4 dengan codec H.264
- Bitrate: 1000-3000 kbps

### **Tools untuk Convert Video:**
- **Online:** CloudConvert, Online-Convert
- **Software:** HandBrake (gratis), VLC Media Player
- **Command Line:** FFmpeg

### **Contoh Convert dengan FFmpeg:**
```bash
ffmpeg -i input-video.mov -c:v libx264 -c:a aac -b:v 2000k special-video.mp4
```

## 🌟 **Auto-Load System:**
Website sudah diset untuk mencari video dengan nama:
1. `special-video.mp4` (prioritas utama)
2. `video-spesial.mp4` 
3. `untuk-sayang.mp4`
4. `my-video.mp4`
5. `love-video.mp4`

Jika video ditemukan, akan otomatis loaded dan siap diputar! 💖

## 🚨 **Troubleshooting:**

**Video tidak muncul?**
- Check nama file sudah benar
- Pastikan format video didukung browser
- Coba buka Developer Tools (F12) untuk lihat error

**Video lag/loading lama?**
- Compress ukuran video
- Convert ke format MP4
- Check koneksi internet

**Auto-play tidak jalan?**
- Browser modern block auto-play by default
- User harus klik play manual (policy browser)

## 💕 **Selamat Menikmati!**
Website romantis siap pakai untuk pacar tersayang! ✨