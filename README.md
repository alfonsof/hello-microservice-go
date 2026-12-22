# hello-microservice-go

Minimal microservice in Go (`net/http`) with `/health` and `/hello` endpoints, packaged in a Docker container.

## Endpoints

- `GET /health` -> `200` `{"status":"UP"}`
- `GET /hello` -> `200` `{"message":"Hello World"}`

## Run

You can run this microservice either with Docker or locally using Go.

### With Docker

```bash
docker build -t hello-microservice-go .
docker run --rm -p 8080:8080 hello-microservice-go
```

### Locally

```bash
go run ./app
```

## Verification

```bash
curl -sf http://localhost:8080/health
curl -sf http://localhost:8080/hello
```

## License

This code is released under the MIT License. See LICENSE file.
