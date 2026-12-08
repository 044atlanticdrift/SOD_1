# Практика 2. Сбор данных через API и из HTML

Ноутбук `02_api_html_template.ipynb` загружает данные из трёх API, преобразует ответы в таблицы pandas и собирает карточки книг с первых трёх страниц учебного каталога. Для своего источника используется набор велопроката из первой практики.

## Запуск

Выполните команды из корня репозитория и откройте ноутбук в JupyterLab. Для запросов к API и каталогу нужен доступ в интернет.

**macOS или Linux**

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
jupyter lab
```

**Windows PowerShell**

```powershell
py -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\jupyter-lab.exe
```

**Docker**

```bash
docker compose up --build -d
docker compose logs lab
```

Откройте JupyterLab и введите токен из журнала контейнера. После работы выполните `docker compose down`. [Открыть JupyterLab](http://127.0.0.1:8888/lab)

## Данные

| Файл в `data/raw/` | Источник |
| --- | --- |
| `posts.csv` | Учебные записи JSONPlaceholder |
| `currency_rates.csv` | Курсы Банка России через сервис CBR XML Daily |
| `weather_hourly.csv` | Почасовая температура в Санкт-Петербурге из Open-Meteo |
| `books_pages1-3.csv` | 60 карточек из учебного каталога Books to Scrape |
| `trips2500.csv` | Синтетические поездки велопроката из первой практики |
| `my_source_probe.csv` | Первые 10 строк из `trips2500.csv` |

В каталоге сохранены CSV со снимками, полученными при запуске. Для повторной загрузки выберите **Kernel → Restart Kernel and Run All**. Курсы валют и прогноз погоды обновятся по данным источников.
