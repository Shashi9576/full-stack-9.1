# -------- Build stage --------
FROM node:20-alpine AS build
WORKDIR /app
COPY frontend/package.json frontend/package-lock.json* ./
# install dependencies (uses package.json only; lockfile if present)
RUN npm ci --silent || npm install --silent
COPY frontend/ .
RUN npm run build

# -------- Production stage (nginx) --------
FROM nginx:stable-alpine AS production
# Remove default nginx website
RUN rm -rf /usr/share/nginx/html/*
# Copy custom nginx config
COPY nginx.conf /etc/nginx/conf.d/default.conf
# Copy build artifacts from the previous stage
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
