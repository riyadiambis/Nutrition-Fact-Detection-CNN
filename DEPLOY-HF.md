# Panduan Hosting di Hugging Face Space

Kenapa Hugging Face Space: versi gratisnya (CPU basic, 2 vCPU, RAM 16 GB) cukup untuk TensorFlow + PaddleOCR. Streamlit Community Cloud hanya kasih RAM sekitar 1 GB, makanya app ini dulu harus dibatasi thread-nya dan gampang mati.

Semua berkas yang dibutuhkan sudah ada di repo ini: `Dockerfile`, `README.md` (berisi pengaturan Space di bagian atas), `app.py`, `requirements.txt`, dan model `bestv3.1.keras`.

## Langkah (cukup lewat browser)

1. Masuk ke akun Hugging Face (akun yang dipakai untuk Space PA KB juga bisa).
2. Buka **New Space**, isi:
   - Space name: misalnya `scanner-gizi-cerdas`
   - SDK: **Docker**, template **Blank**
   - Hardware: **CPU basic (free)**
   - Visibility: Public (kalau mau dipamerkan di CV) atau Private
3. Setelah Space dibuat, buka tab **Files** lalu **Add file > Upload files**.
4. Unggah 6 berkas ini sekaligus: `Dockerfile`, `README.md`, `app.py`, `requirements.txt`, `packages.txt`, `bestv3.1.keras`. Hugging Face otomatis menangani berkas model yang besar (55 MB).
   - Saat diminta, timpa `README.md` bawaan Space dengan yang dari repo ini, karena bagian atasnya berisi `sdk: docker` dan `app_port: 8501`.
5. Klik **Commit changes to main**. Space mulai build (sekitar 10 sampai 15 menit untuk build pertama karena TensorFlow dan Paddle besar).
6. Setelah status jadi **Running**, coba unggah satu foto tabel gizi. Proses pertama lebih lama karena PaddleOCR mengunduh model OCR-nya dulu.

## Lewat git (opsional)

```bash
git clone https://huggingface.co/spaces/<akun>/scanner-gizi-cerdas
cd scanner-gizi-cerdas
git lfs install
git lfs track "*.keras"
# salin 6 berkas di atas ke folder ini
git add .gitattributes .
git commit -m "Pasang Scanner Gizi Cerdas"
git push
```

Hugging Face menolak berkas lebih dari 10 MB tanpa Git LFS, makanya `git lfs track` wajib. Saat `git push` diminta password, pakai **Access Token** (Settings > Access Tokens, jenis Write), bukan password akun.

## Catatan

- Space gratis tertidur kalau 48 jam tidak dibuka. Saat dibuka lagi, dia bangun sendiri (sekitar 1 sampai 2 menit).
- Kalau build gagal, buka tab **Logs > Build** dan salin pesan error terakhirnya.
