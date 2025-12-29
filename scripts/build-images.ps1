# PowerShell Script para build das imagens Docker

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Fazendo build das imagens Docker" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Verificar se estamos usando Minikube
if (Get-Command minikube -ErrorAction SilentlyContinue) {
    Write-Host "`nConfigurando para usar o Docker do Minikube..." -ForegroundColor Yellow
    & minikube -p minikube docker-env --shell powershell | Invoke-Expression
}

# Build frontend
Write-Host "`n1. Building frontend..." -ForegroundColor Yellow
Set-Location services\frontend
docker build -t frontend:latest .
Set-Location ..\..

# Build backend
Write-Host "`n2. Building backend..." -ForegroundColor Yellow
Set-Location services\backend
docker build -t backend:latest .
Set-Location ..\..

# Build data-service
Write-Host "`n3. Building data-service..." -ForegroundColor Yellow
Set-Location services\data-service
docker build -t data-service:latest .
Set-Location ..\..

Write-Host "`n✅ Build concluído!" -ForegroundColor Green
