# Oficjalny obraz Pythona
FROM python:3.11-slim

# Zmienne środowiskowe (bardzo dobre praktyki)
ENV PYTHONUNBUFFERED=1
ENV PYTHONIOENCODING=utf-8

# Katalog roboczy
WORKDIR /app

# Kopiujemy TYLKO requirements (ważne dla cache Dockera)
COPY requirements.txt .

# Instalacja bibliotek
RUN pip install --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt \
    && python -m ipykernel install --name python311 --display-name "Python 3.11 (Docker)"

# Kopiujemy resztę projektu
COPY . .

# Port Jupytera
EXPOSE 8888

# Start Jupyter Notebook
CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--allow-root", "--no-browser", "--notebook-dir=/app"]
