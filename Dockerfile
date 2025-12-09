# 1. Image Node officielle
FROM node:20-slim

# 2. Répertoire de travail
WORKDIR /app

# 3. Copier package.json et installer dépendances
COPY package.json .
RUN npm install --omit=dev

# 4. Copier le reste
COPY . .

# 5. Exposer le port
EXPOSE 3000

# 6. Commande de démarrage
CMD ["npm", "start"]
