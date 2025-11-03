.PHONY: build test lint container run

build:
    go build -o bin/myservice ./cmd/myservice

test:
    go test ./... -cover

lint:
    staticcheck ./...

container: build
    docker build -t myorg/myservice:dev .

run:
    go run ./cmd/myservice
