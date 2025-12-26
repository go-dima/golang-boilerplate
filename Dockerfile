FROM golang:1.24-bullseye AS builder

ARG BUILD_DIR=/build
ARG BIN_DIR=${BUILD_DIR}/bin

WORKDIR ${BUILD_DIR}

# Install go modules
COPY ./go.* ${BUILD_DIR}/
COPY api ${BUILD_DIR}/api

RUN go mod download

COPY internal ${BUILD_DIR}/internal
COPY cmd ${BUILD_DIR}/cmd

# Build the server
RUN go build -o ${BIN_DIR}/server ${BUILD_DIR}/cmd/server/main.go

##################
#### APP IMAGE ###
##################
FROM debian:12-slim AS app

ARG BUILDER_BIN_DIR=/build/bin

# Update ca-certificates
RUN apt-get update && \
    apt-get install --no-install-recommends -y ca-certificates && \
    update-ca-certificates 2>/dev/null && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Add non-root user
RUN addgroup --group --gid 1000 app && \
    adduser --uid 1000 --gid 1000 --disabled-password app

# Prepare for execution
USER app
WORKDIR /app

COPY --from=builder ${BUILDER_BIN_DIR}/server /app/server

EXPOSE 8000

ENTRYPOINT ["/app/server"]
