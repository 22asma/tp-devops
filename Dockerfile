# Image de base : Python officiel, version légère
FROM python:3.11-slim

# Réglages Python adaptés aux conteneurs
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    APP_VERSION=1.0.0

# Dossier de travail dans le conteneur
WORKDIR /app

# 1) Dépendances d'abord : cette couche reste en cache tant que requirements.txt ne change pas
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 2) Code ensuite
COPY . .

# Sécurité : utilisateur sans privilèges
RUN useradd --create-home appuser && chown -R appuser /app
USER appuser

# Documente le port écouté
EXPOSE 8000

# Commande de démarrage : 0.0.0.0 pour être joignable depuis l'hôte
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]