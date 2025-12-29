#!/bin/bash

echo "========================================"
echo "Fazendo build das imagens Docker"
echo "========================================"

# Verificar se estamos usando Minikube
if command -v minikube &> /dev/null; then
    echo "Configurando para usar o Docker do Minikube..."
    eval $(minikube docker-env)
fi

# Build frontend
echo ""
echo "1. Building frontend..."
cd services/frontend
docker build -t frontend:latest .
cd ../..

# Build backend
echo ""
echo "2. Building backend..."
cd services/backend
docker build -t backend:latest .
cd ../..

# Build data-service
echo ""
echo "3. Building data-service..."
cd services/data-service
docker build -t data-service:latest .
cd ../..

echo ""
echo "✅ Build concluído!"
