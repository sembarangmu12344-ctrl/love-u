# 🎯 CARA MENJALANKAN WEBSITE VIDEO

## 🚨 **PENTING: Jangan Buka File HTML Langsung!**

Yang Anda lihat di screenshot adalah masalah CORS karena membuka file HTML langsung. Browser memblokir akses ke file video lokal untuk keamanan.

## ✅ **Solusi Mudah (Pilih Salah Satu):**

### **Opsi 1: Gunakan Script Otomatis (Termudah)**
1. **Double-click** file `start-server.bat` (Windows)
2. **Atau** double-click file `start-server.ps1` (PowerShell)
3. Browser akan otomatis terbuka di `http://localhost:8000`
4. Website video langsung jalan! 🎉

### **Opsi 2: Manual Command Prompt**
1. **Buka Command Prompt** di folder website
2. **Ketik:** `python -m http.server 8000`
3. **Buka browser** ke: `http://localhost:8000`

### **Opsi 3: VS Code Live Server (Paling Recommended)**
1. **Install VS Code** (gratis)
2. **Install extension "Live Server"**
3. **Buka folder website di VS Code**
4. **Right-click `index.html`** > "Open with Live Server"
5. **Otomatis buka di browser dengan URL yang benar!**

### **Opsi 4: Node.js http-server**
```bash
npm install -g http-server
cd folder-website-anda
http-server
```

## 📁 **Pastikan Struktur File Benar:**

```
📁 project%20cb/ (folder website Anda)
├── 📄 index.html
├── 📄 styles.css
├── 📄 script.js
├── 📄 start-server.bat ← Script auto start
├── 📁 videos/
│   └── 🎥 special-video.mp4 ← Video Anda (HARUS nama ini!)
```

## 🎯 **Yang Harus Dilakukan Sekarang:**

### **Step 1: Check Video File**
- Pastikan video ada di folder `videos/`
- Nama file HARUS: `special-video.mp4`
- Format: MP4 (H.264)

### **Step 2: Jalankan Server**
- **JANGAN** buka `index.html` langsung
- **Gunakan** salah satu cara server di atas
- **URL harus** `http://localhost:8000` (bukan `file://`)

### **Step 3: Test**
- Buka `http://localhost:8000`
- Video harus langsung muncul
- Kalau masih error, lihat console (F12)

## 🔧 **Troubleshoot:**

### **Jika masih tidak muncul:**
1. **Check console error** (F12 > Console)
2. **Verify file path**: apakah `videos/special-video.mp4` ada?
3. **Test sample video**: klik button test di website
4. **Check file size**: jangan terlalu besar (< 100MB)

### **Jika Python tidak installed:**
1. **Download Python** dari python.org
2. **Atau gunakan VS Code Live Server** (lebih mudah!)
3. **Atau install Node.js** untuk http-server

## 🎉 **Setelah Berhasil:**

- Video akan langsung tampil dan bisa diputar
- Semua animasi romantis akan jalan
- Upload video baru juga akan berfungsi
- Website siap untuk pacar! 💕

---

**TL;DR: Double-click `start-server.bat` dan buka `http://localhost:8000` di browser!** 🚀