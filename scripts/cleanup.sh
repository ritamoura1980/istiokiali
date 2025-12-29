#!/bin/bash

echo "========================================"
echo "Limpando recursos do cluster Kubernetes"
echo "========================================"

# 1. Deletar namespace demo-istio
echo -e "\n1. Removendo namespace demo-istio..."
kubectl delete namespace demo-istio --ignore-not-found=true

# 2. Desinstalar Istio
echo -e "\n2. Removendo Istio..."
if command -v istioctl &> /dev/null; then
    istioctl uninstall --purge -y
else
    echo "istioctl não encontrado. Pulando desinstalação do Istio."
fi

# 3. Deletar addons
echo -e "\n3. Removendo addons (Kiali, Prometheus, Grafana, Jaeger)..."
kubectl delete -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/kiali.yaml --ignore-not-found=true
kubectl delete -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/prometheus.yaml --ignore-not-found=true
kubectl delete -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/grafana.yaml --ignore-not-found=true
kubectl delete -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/jaeger.yaml --ignore-not-found=true

# 4. Deletar namespace istio-system
echo -e "\n4. Removendo namespace istio-system..."
kubectl delete namespace istio-system --ignore-not-found=true

# 5. Limpar webhooks remanescentes
echo -e "\n5. Limpando webhooks remanescentes..."
kubectl delete validatingwebhookconfiguration --selector=app=istio --ignore-not-found=true
kubectl delete mutatingwebhookconfiguration --selector=app=istio --ignore-not-found=true

echo -e "\n✅ Limpeza concluída!"
echo -e "\nPara reinstalar, execute os scripts na ordem:"
echo "  1. ./scripts/install-istio.sh"
echo "  2. ./scripts/build-images.sh"
echo "  3. ./scripts/deploy.sh"
