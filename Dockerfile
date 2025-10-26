# --- STAGE 1: Build Binary ---
# Gunakan image Go (alpine) untuk kompilasi
FROM golang:1.21-alpine AS builder

WORKDIR /src

# 1. Salin HANYA file main.go Anda
COPY main.go .

# 2. Build file tunggal tersebut
ENV CGO_ENABLED=0
RUN go build -o /app -ldflags '-w -s' main.go


# --- STAGE 2: Final Image (Super Kecil) ---
# Bagian ini sama persis
FROM scratch

# Salin binary dari stage builder
COPY --from=builder /app /app

# (Opsional) Jalankan sebagai non-root
USER 1001

# Asumsi server Anda berjalan di port 8080
EXPOSE 8080

# Perintah untuk menjalankan binary
CMD [ "/app" ]