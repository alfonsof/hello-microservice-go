FROM golang:1.23-alpine AS build
WORKDIR /app
COPY go.mod ./
RUN go mod download
COPY app ./app
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o /hello-microservice-go ./app

FROM gcr.io/distroless/static-debian12:nonroot
WORKDIR /
COPY --from=build /hello-microservice-go /hello-microservice-go
EXPOSE 8080
ENV PORT=8080
ENTRYPOINT ["/hello-microservice-go"]
