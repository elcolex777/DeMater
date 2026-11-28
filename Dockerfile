FROM python:3.12-slim
RUN apt-get update && apt-get install -y --no-install-recommends \
      ffmpeg libgomp1 libsndfile1 unzip \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY requirements-docker.txt .
RUN pip install --no-cache-dir -r requirements-docker.txt
# Pre-download faster-whisper "small" (int8, CPU) into image cache (before COPY so it caches)
RUN python -c "from faster_whisper import WhisperModel; WhisperModel('small', device='cpu', compute_type='int8'); print('whisper cached')"
COPY . .
# Vosk RU model (zip must be pre-downloaded into models/ before build)
RUN cd models && test -d vosk-model-small-ru-0.22 || (unzip -q vosk-model-small-ru-0.22.zip && rm -f vosk-model-small-ru-0.22.zip)
ENV DEMATBOT_MODEL_PATH=models/vosk-model-small-ru-0.22
EXPOSE 8070
CMD ["python", "-m", "uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8070"]
