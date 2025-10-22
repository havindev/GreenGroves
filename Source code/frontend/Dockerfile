# Frontend Dockerfile for React + Vite
FROM node:20-alpine as build

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all files
COPY . .

# Create .env file with build args
ARG VITE_API_BASE_URL
ARG VITE_APP_NAME
ARG VITE_APP_URL
RUN echo "VITE_API_BASE_URL=$VITE_API_BASE_URL" > .env && \
    echo "VITE_APP_NAME=$VITE_APP_NAME" >> .env && \
    echo "VITE_APP_URL=$VITE_APP_URL" >> .env

# Build app
RUN npm run build

# Production stage - use nginx to serve
FROM nginx:alpine

# Copy built files from build stage
COPY --from=build /app/dist /usr/share/nginx/html

# Copy nginx config
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]

