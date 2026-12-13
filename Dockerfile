# Stage 1: Build static Go binary
FROM golang:1.23-alpine AS builder
WORKDIR /app

COPY go.mod ./
COPY *.go ./
RUN go mod tidy && CGO_ENABLED=0 GOOS=linux go build -o server .

# Stage 2: Minimal production runtime image
FROM alpine:3.20
WORKDIR /app
COPY --from=builder /app/server .

EXPOSE 8080
CMD ["./server"]
