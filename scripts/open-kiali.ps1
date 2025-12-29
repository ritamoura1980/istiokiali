# PowerShell Script para abrir o Kiali

Write-Host "Abrindo Kiali..." -ForegroundColor Cyan
Write-Host "✅ Kiali estará disponível em: http://localhost:20001" -ForegroundColor Green
Write-Host "Pressione Ctrl+C para parar o port-forward`n" -ForegroundColor Yellow

# Esperar um pouco e abrir o browser
Start-Sleep -Seconds 2
Start-Process "http://localhost:20001"

# Fazer port-forward do Kiali
kubectl port-forward -n istio-system svc/kiali 20001:20001
