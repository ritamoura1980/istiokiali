# Script de Limpeza do Cluster

Write-Host "========================================"
Write-Host "Limpando recursos do cluster Kubernetes"
Write-Host "========================================"

# 1. Deletar namespace demo-istio
Write-Host "`n1. Removendo namespace demo-istio..."
kubectl delete namespace demo-istio --ignore-not-found=true

# 2. Desinstalar Istio
Write-Host "`n2. Removendo Istio..."
if (Test-Path ".\istioctl.exe") {
    .\istioctl.exe uninstall --purge -y
} else {
    Write-Host "istioctl não encontrado. Pulando desinstalação do Istio."
}

# 3. Deletar addons
Write-Host "`n3. Removendo addons (Kiali, Prometheus, Grafana, Jaeger)..."
kubectl delete -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/kiali.yaml --ignore-not-found=true
kubectl delete -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/prometheus.yaml --ignore-not-found=true
kubectl delete -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/grafana.yaml --ignore-not-found=true
kubectl delete -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/jaeger.yaml --ignore-not-found=true

# 4. Deletar namespace istio-system
Write-Host "`n4. Removendo namespace istio-system..."
kubectl delete namespace istio-system --ignore-not-found=true

# 5. Limpar webhooks remanescentes
Write-Host "`n5. Limpando webhooks remanescentes..."
kubectl delete validatingwebhookconfiguration --selector=app=istio --ignore-not-found=true
kubectl delete mutatingwebhookconfiguration --selector=app=istio --ignore-not-found=true

Write-Host "`n✅ Limpeza concluída!"
Write-Host "`nPara reinstalar, execute os scripts na ordem:"
Write-Host "  1. .\scripts\install-istio.ps1"
Write-Host "  2. .\scripts\build-images.ps1"
Write-Host "  3. .\scripts\deploy.ps1"
