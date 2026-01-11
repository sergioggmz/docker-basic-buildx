# docker-basic-buildx

Aplicación básica que permite ejecutar un proceso cada 5 segundos.

Comandos permitidos

````
npm install
npm run test
npm start
````

# Comandos importantes

## BUILDX
[Buildx Referencia] (https://docs.docker.com/build/building/multi-platform/#getting-started)

```
- docker buildx build --platform linux/amd64,linux/arm64,linux/arm/v7 -t sergioggmz/cron-ticker:latest --push .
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
```
