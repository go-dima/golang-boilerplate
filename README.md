# Go gRPC Boilerplate

A minimal Go gRPC service boilerplate with devcontainer support.

## Services

### BoilerplateService

- **Health** - Returns `{"status": "ok"}`
- **Echo** - Echoes back the input message (max 10 characters, otherwise returns error)

## Quick Start

### Using DevContainer (Recommended)

1. Open in VS Code with Remote Containers extension
2. Reopen in container
3. Run the server:
   ```bash
   task run
   ```

### Using Docker

```bash
# Build image
task docker:build

# Run container
task docker:run
```

The server will be available at `localhost:8000`.

### Local Development

Prerequisites:
- Go 1.22+
- protoc
- [Task](https://taskfile.dev) runner

Install Task:
```bash
# macOS
brew install go-task

# Linux
sh -c "$(curl --location https://taskfile.dev/install.sh)" -- -d -b /usr/local/bin

# Go
go install github.com/go-task/task/v3/cmd/task@latest
```

```bash
# Install proto plugins
task proto:install

# Generate proto code
task proto:build

# Run the server
task run
```

## Available Tasks

```bash
task proto:install  # Install protoc plugins
task proto:build    # Generate Go code from proto files
task build          # Build the server binary
task run            # Run the server
task tidy           # Tidy go modules
task docker:build   # Build Docker image
task docker:run     # Run Docker container
```

## Testing with grpcurl

```bash
# Health check
grpcurl -plaintext localhost:8000 boilerplate.v1.BoilerplateService/Health

# Echo (valid)
grpcurl -plaintext -d '{"message": "hello"}' localhost:8000 boilerplate.v1.BoilerplateService/Echo

# Echo (error - message too long)
grpcurl -plaintext -d '{"message": "hello world!"}' localhost:8000 boilerplate.v1.BoilerplateService/Echo
```

## Project Structure

```
.
├── api/
│   ├── gen/           # Generated Go code
│   └── proto/         # Proto definitions
├── cmd/
│   └── server/        # Server entry point
├── internal/
│   └── server/        # Service implementation
├── .devcontainer/     # DevContainer configuration
├── Dockerfile         # Production container
├── Taskfile.yml       # Task automation
└── go.mod             # Go module
```
