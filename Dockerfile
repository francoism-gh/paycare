# Image de base : Python 3.11 allégé
FROM python:3.11-slim

# Dossier où l'on range le code
WORKDIR /app

# Installer la dépendance (version récente, comme la solution Jedha)
RUN pip install --no-cache-dir pandas

# Copier le script ETL dans /app
COPY etl.py /app/etl.py

# Se placer dans le dossier du volume : c'est là que le script lit et écrit ses CSV
WORKDIR /app/data

# Commande lancée au démarrage du conteneur
CMD ["python", "/app/etl.py"]