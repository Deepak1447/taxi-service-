# Use lightweight Nginx to serve static HTML
FROM nginx:alpine

# Set working directory inside container
WORKDIR /usr/share/nginx/html

# Remove default nginx files
RUN rm -rf ./*

# Copy your frontend files (index.html and any CSS/JS/images if present)
COPY . .

# Expose port 80 for HTTP traffic
EXPOSE 80

# Nginx runs by default in this image, no CMD needed

