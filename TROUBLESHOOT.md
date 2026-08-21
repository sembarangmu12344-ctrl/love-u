# 🚨 Video Tidak Tampil - Panduan Troubleshoot

## 🎯 **Penyebab Umum & Solusi:**

### **1. 📁 File Video Tidak Ditemukan**
**Masalah:** Path video salah atau file tidak ada
**Solusi:**
- Pastikan file ada di folder `videos/`
- Nama file harus persis: `special-video.mp4`
- Check case sensitivity (huruf besar/kecil)

### **2. 🌐 Local File Access (CORS Error)**
**Masalah:** Browser block akses file lokal untuk keamanan
**Solusi:** Gunakan local server, JANGAN buka file HTML langsung!

#### **Cara Buat Local Server:**

**Opsi 1: Python (Simple HTTP Server)**
```bash
# Python 3
python -m http.server 8000

# Python 2  
python -m SimpleHTTPServer 8000
```

**Opsi 2: Node.js (http-server)**
```bash
npm install -g http-server
http-server
```

**Opsi 3: PHP**
```bash
php -S localhost:8000
```

**Opsi 4: VS Code Live Server Extension**
- Install extension "Live Server"
- Right click HTML file > "Open with Live Server"

### **3. 📱 Format Video Tidak Didukung**
**Browser Support:**
- ✅ **MP4** (H.264) - Semua browser
- ✅ **WebM** (VP8/VP9) - Chrome, Firefox
- ❌ **AVI** - Tidak didukung web
- ❌ **MOV** - Limited support

**Solusi:** Convert ke MP4
```bash
# FFmpeg command
ffmpeg -i input.avi -c:v libx264 -c:a aac special-video.mp4
```

### **4. 📊 Ukuran File Terlalu Besar**
**Masalah:** Loading lama atau timeout
**Solusi:** 
- Compress video < 50MB untuk web
- Gunakan bitrate rendah (1000-3000 kbps)

### **5. 🔧 Path Relatif vs Absolut**
**File Structure yang Benar:**
```
website/
├── index.html
├── styles.css
├── script.js
├── videos/
│   └── special-video.mp4  ← File video di sini
```

## 🔍 **Cara Debug:**

### **1. Buka Developer Tools (F12)**
- **Console Tab:** Lihat error JavaScript
- **Network Tab:** Check apakah video ter-download
- **Elements Tab:** Inspect video element

### **2. Check Console Errors:**
**Error Umum:**
```
❌ "Failed to load resource" = File tidak ditemukan
❌ "CORS policy" = Butuh local server  
❌ "Format error" = Video format tidak didukung
❌ "Network error" = Connection/loading issue
```

### **3. Test Step by Step:**
1. **Test Sample Video Online** (ada di website)
2. **Test dengan Video Lokal Kecil** (< 10MB)
3. **Check Network Tab** saat loading
4. **Verify File Path** di Elements tab

## 🎯 **Quick Fix Checklist:**

### ✅ **Basic Checks:**
- [ ] File video ada di folder `videos/`
- [ ] Nama file: `special-video.mp4`
- [ ] Format: MP4 (H.264)
- [ ] Ukuran: < 50MB
- [ ] Buka via local server (bukan file:// )

### ✅ **Advanced Checks:**
- [ ] Browser support format video
- [ ] No CORS errors di console
- [ ] Video metadata valid
- [ ] Network connection OK

## 🛠️ **Tools Recommended:**

### **Video Converter:**
- **HandBrake** (free, best quality)
- **FFmpeg** (command line)
- **Online-Convert.com** (online)
- **CloudConvert** (online)

### **Local Server:**
- **VS Code Live Server** (easiest)
- **Python HTTP Server** (built-in)
- **XAMPP** (full stack)

### **Video Optimization:**
```bash
# FFmpeg - Optimize untuk web
ffmpeg -i input.mp4 -c:v libx264 -crf 23 -preset medium -c:a aac -b:a 128k -movflags +faststart special-video.mp4
```

## 💡 **Pro Tips:**

1. **Selalu test dengan sample video online dulu**
2. **Gunakan format MP4 dengan H.264 codec**
3. **Pastikan video punya faststart flag untuk streaming**
4. **Compress video sebelum upload ke web**
5. **Test di browser berbeda (Chrome, Firefox, Safari)**

## 🆘 **Still Not Working?**

**Coba urutan ini:**
1. Test sample video online (button di troubleshoot dialog)
2. Convert video ke MP4 format
3. Reduce ukuran file < 20MB
4. Gunakan local server
5. Check console untuk error detail

**Masih bermasalah? Share:**
- Browser & version
- Console error message
- File video info (format, size)
- File structure screenshot