# Image untuk Hugging Face Space (SDK Docker).
# Space gratis "CPU basic" punya RAM 16 GB, cukup untuk TensorFlow + PaddleOCR
# yang tidak muat di server 1 GB.
FROM python:3.11-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends libgl1 libglib2.0-0 libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# Space menjalankan container sebagai user id 1000, jadi folder kerja dan
# cache model PaddleOCR (~/.paddlex) harus milik user ini
RUN useradd -m -u 1000 user
USER user
ENV HOME=/home/user \
    PATH=/home/user/.local/bin:$PATH \
    PYTHONUNBUFFERED=1
WORKDIR /home/user/app

COPY --chown=user requirements.txt .
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

COPY --chown=user . .

EXPOSE 8501
# XSRF dan CORS dimatikan karena Space menampilkan app di dalam iframe;
# tanpa ini unggah foto lewat st.file_uploader dibalas 403
CMD ["streamlit", "run", "app.py", \
     "--server.port=8501", "--server.address=0.0.0.0", \
     "--server.enableXsrfProtection=false", "--server.enableCORS=false"]
