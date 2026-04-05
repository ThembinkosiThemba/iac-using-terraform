FROM golang:1.25-alpine AS builder
WORKDIR /app
COPY go.mod ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o /app/api main.go
RUN chmod +x /app/api
EXPOSE 8080
CMD ["/app/api"]
