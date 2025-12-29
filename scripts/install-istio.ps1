# PowerShell Script para instalar Istio e Kiali

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Instalando Istio e Kiali" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Verificar se o Kubernetes está rodando
Write-Host "`nVerificando cluster Kubernetes..." -ForegroundColor Yellow
kubectl cluster-info 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Erro: Kubernetes não está rodando!" -ForegroundColor Red
    Write-Host "Por favor, inicie o Minikube ou outro cluster Kubernetes" -ForegroundColor Red
    exit 1
}

# Instalar Istio
Write-Host "`n1. Instalando Istio..." -ForegroundColor Yellow
istioctl install --set profile=demo -y

# Habilitar injeção automática de sidecars
Write-Host "`n2. Habilitando injeção automática de sidecars no namespace default..." -ForegroundColor Yellow
kubectl label namespace default istio-injection=enabled --overwrite

# Instalar addons (Kiali, Prometheus, Grafana, Jaeger)
Write-Host "`n3. Instalando addons do Istio (Kiali, Prometheus, Grafana, Jaeger)..." -ForegroundColor Yellow
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/prometheus.yaml
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/kiali.yaml
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/grafana.yaml
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/jaeger.yaml

# Aguardar os pods ficarem prontos
Write-Host "`n4. Aguardando pods do Istio ficarem prontos..." -ForegroundColor Yellow
kubectl wait --for=condition=available --timeout=300s deployment --all -n istio-system

Write-Host "`n✅ Instalação concluída!" -ForegroundColor Green
Write-Host "`nPara acessar o Kiali, execute:" -ForegroundColor Cyan
Write-Host "  kubectl port-forward -n istio-system svc/kiali 20001:20001" -ForegroundColor White
Write-Host "`nPara acessar o Grafana, execute:" -ForegroundColor Cyan
Write-Host "  kubectl port-forward -n istio-system svc/grafana 3000:3000" -ForegroundColor White
Write-Host "`nPara acessar o Jaeger, execute:" -ForegroundColor Cyan
Write-Host "  kubectl port-forward -n istio-system svc/tracing 16686:16686" -ForegroundColor White
