# /app /usr /lib
FROM --platform=$BUILDPLATFORM node:24-alpine

# cd /app
WORKDIR /app

# destination /app
COPY package.json ./

# Dependencies installation
RUN npm install

# destination /app
COPY . .

# realize testing
RUN npm run test

# Eliminar archivos y directorios no necesarios para producción
RUN rm -rf tests && rm -rf node_modules

# Unicamente las dependencias de prod
RUN npm install --prod

# command image run
CMD ["node","app.js"]