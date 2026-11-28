# Что изменено (28.11.2026)

## Docker-деплой (новое)
- `Dockerfile` — образ python-slim + ffmpeg + vosk-модель внутри, uvicorn на 8070
- `docker-compose.yml` — сервис demater, порт 8070, restart unless-stopped
- `requirements-docker.txt` — облегчённые зависимости для web-чата (без torch)

## Web Chat (index.html)
- Конфетти-фонтан (~3 с) при появлении запиканного аудио (vanilla JS, canvas)
- Клиентская склейка видео: ffmpeg.wasm подменяет аудиодорожку оригинала
  на зацензурированную прямо в браузере (без нагрузки на сервер)
- Блок «Зацензурированное видео»: стиль как у аудио-карточек, ссылка «Скачать»
  справа, видеоплеер на всю ширину блока, max-height 500px (object-fit: contain),
  превью первого кадра (poster) вместо чёрного экрана

## Backend (app.py)
- Только раздача статики: StaticFiles-mount для /static (ffmpeg.wasm)

## static/ffmpeg/ (новое, ~31 МБ)
- ffmpeg.wasm UMD (@ffmpeg/ffmpeg 0.12.10 + @ffmpeg/core 0.12.6), отдаётся с сервера,
  CDN не нужен. Нужен для клиентской склейки видео.

## Не включено в архив
- models/vosk-model-small-ru-0.22/ — скачивается по ссылке в models/README.md
  (или вшивается в образ при сборке Docker)
