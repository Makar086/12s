# Использую GitHub Container Registry, т.к. Docker Hub недоступен
FROM golang:1.26-alpine AS builder

WORKDIR /12s

COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o main ./main.go

FROM alpine:3.19

WORKDIR /12s

COPY --from=builder /12s/main .

EXPOSE 8080

CMD ["./main"]
