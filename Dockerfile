# Stage 1: Build static assets with Parcel
FROM node:22-alpine AS builder
WORKDIR /app
COPY package.json package-lock.json* .
RUN npm ci
COPY . .
RUN npx parcel build "src/index.html" --dist-dir "dist" --public-url "/"

# Stage 2: Serve compiled output with Nginx
FROM nginx:1.27-alpine AS runtime
COPY --from=builder /app/dist /usr/share/nginx/html
