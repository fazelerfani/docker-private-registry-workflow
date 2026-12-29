#!/usr/bin/env bash
set -euo pipefail

REGISTRY_PORT=5001
IMAGE_NAME="memcached"
IMAGE_TAG="latest"
CONTAINER_NAME="memcached_instance"

echo "[1/6] Spinning up local private Docker registry on port ${REGISTRY_PORT}..."
docker run -d -p "${REGISTRY_PORT}:5000" --restart=always --name local-registry registry:2 2>/dev/null || true

echo "[2/6] Pulling base image from upstream Docker Hub..."
docker pull "${IMAGE_NAME}:${IMAGE_TAG}"

echo "[3/6] Tagging and pushing image to private registry (localhost:${REGISTRY_PORT})..."
docker tag "${IMAGE_NAME}:${IMAGE_TAG}" "localhost:${REGISTRY_PORT}/${IMAGE_NAME}:${IMAGE_TAG}"
docker push "localhost:${REGISTRY_PORT}/${IMAGE_NAME}:${IMAGE_TAG}"

echo "[4/6] Cleaning up local images to simulate isolated developer environment..."
docker image rm -f "${IMAGE_NAME}:${IMAGE_TAG}" "localhost:${REGISTRY_PORT}/${IMAGE_NAME}:${IMAGE_TAG}"

echo "[5/6] Pulling the verified image from the internal registry..."
docker pull "localhost:${REGISTRY_PORT}/${IMAGE_NAME}:${IMAGE_TAG}"

echo "[6/6] Running container from internal registry..."
docker rm -f "${CONTAINER_NAME}" 2>/dev/null || true
docker run -d -p 11211:11211 --name "${CONTAINER_NAME}" "localhost:${REGISTRY_PORT}/${IMAGE_NAME}:${IMAGE_TAG}"

echo ""
echo "=== Workflow Completed Successfully ==="
docker ps --filter "name=${CONTAINER_NAME}"
