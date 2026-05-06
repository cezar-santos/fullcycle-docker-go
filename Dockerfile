# Estágio 1: build
FROM golang:1.21-alpine AS builder

WORKDIR /app
COPY go.mod .
COPY main.go .

RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o app .

# Estágio 2: imagem final
FROM scratch

COPY --from=builder /app/app /app

ENTRYPOINT ["/app"]