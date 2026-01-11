# Base image
FROM node:24-alpine AS deps

# Set working directory
WORKDIR /app

# Copy package.json
COPY package.json ./

# Install dependencies
RUN npm install

# Build stage
FROM node:24-alpine AS builder

# Set working directory
WORKDIR /app

# Copy node_modules from deps stage
COPY --from=deps /app/node_modules ./node_modules

# Copy source code
COPY . .
# test application
RUN npm run test

# Production stage
FROM node:24-alpine AS prod-deps
# Set working directory
WORKDIR /app
# Copy package.json
COPY package.json ./
# production dependencies installation
RUN npm install --prod

# runner stage
FROM node:24-alpine AS runner
# Set working directory
WORKDIR /app
# Copy node_modules from deps stage
COPY --from=prod-deps /app/node_modules ./node_modules
# Copy application files
COPY app.js ./
COPY tasks/ ./tasks
# execute the application
CMD ["node", "app.js"]

