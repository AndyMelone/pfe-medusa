#!/bin/sh

if [ -f .env ]; then
  set -a
  . ./.env
  set +a
else
  echo "Erreur : Fichier .env introuvable."
  exit 1
fi

ADMIN_EMAIL=${ADMIN_EMAIL:-admin@medusajs.com}
ADMIN_PASSWORD=${ADMIN_PASSWORD:-supersecret}

yarn run predeploy || {
  echo "Les migrations ont déjà été appliquées ou une erreur s'est produite. Poursuite..."
}

yarn run ecommerce-seed

npx medusa user -e "$ADMIN_EMAIL" -p "$ADMIN_PASSWORD" || {
  echo "L'utilisateur avec l'email $ADMIN_EMAIL existe déjà ou une erreur s'est produite. Poursuite..."
}
  
  echo "Démarrage du serveur (par défaut) sur le port $APP_PORT "
  pm2 start --name medusa-"$STORE_NAME" "yarn run dev --port $APP_PORT"

pm2 logs

