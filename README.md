---
title: Scanner Gizi Cerdas
emoji: 🍬
colorFrom: yellow
colorTo: blue
sdk: docker
app_port: 8501
pinned: false
short_description: Deteksi tabel gizi lalu baca kadar gula dan garam
---

# Scanner Informasi Nilai Gizi

Unggah foto kemasan makanan atau minuman. Model CNN (`bestv3.1.keras`) mencari letak tabel Informasi Nilai Gizi, lalu PaddleOCR membaca teksnya dan aplikasi mengambil nilai **gula** dan **garam/natrium**.

## Alur

1. Foto diubah ke 640 x 640 lalu model memprediksi kotak tabel gizi (x1, y1, x2, y2 dalam skala 0 sampai 1).
2. Potongan tabel dibaca PaddleOCR (bahasa Indonesia).
3. Baris yang memuat kata "gula" atau "garam"/"natrium" dicari, lalu angkanya diambil dari baris itu atau dari teks yang sejajar.

## Menjalankan di laptop

```bash
pip install -r requirements.txt
streamlit run app.py
```

## Hosting

Panduan memasang di Hugging Face Space ada di [DEPLOY-HF.md](DEPLOY-HF.md).
