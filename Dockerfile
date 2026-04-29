# Stage 1: Build/Prepare (not strictly needed for static, but keeps structure for future apps)
FROM alpine:latest AS builder
COPY index.html /build/

# Stage 2: Run with Nginx (tiny, secure, serves static files)
FROM nginx:alpine
COPY --from=builder /build/index.html /usr/share/nginx/html/index.html
EXPOSE 80
