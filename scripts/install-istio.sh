#!/bin/bash

echo "========================================"
echo "Instalando Istio e Kiali"
echo "========================================"

# Verificar se o Kubernetes está rodando
echo "Verificando cluster Kubernetes..."
kubectl cluster-info > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "❌ Erro: Kubernetes não está rodando!"
    echo "Por favor, inicie o Minikube ou outro cluster Kubernetes"
    exit 1
fi

# Instalar Istio
echo ""
echo "1. Instalando Istio..."
istioctl install --set profile=demo -y

# Habilitar injeção automática de sidecars
echo ""
echo "2. Habilitando injeção automática de sidecars no namespace default..."
kubectl label namespace default istio-injection=enabled --overwrite

# Instalar addons (Kiali, Prometheus, Grafana, Jaeger)
echo ""
echo "3. Instalando addons do Istio (Kiali, Prometheus, Grafana, Jaeger)..."
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/prometheus.yaml
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/kiali.yaml
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/grafana.yaml
kubectl apply -f https://raw.githubusercontent.com/istio/istio/release-1.20/samples/addons/jaeger.yaml

# Aguardar os pods ficarem prontos
echo ""
echo "4. Aguardando pods do Istio ficarem prontos..."
kubectl wait --for=condition=available --timeout=300s deployment --all -n istio-system

echo ""
echo "✅ Instalação concluída!"
echo ""
echo "Para acessar o Kiali, execute:"
echo "  kubectl port-forward -n istio-system svc/kiali 20001:20001"
echo ""
echo "Para acessar o Grafana, execute:"
echo "  kubectl port-forward -n istio-system svc/grafana 3000:3000"
echo ""
echo "Para acessar o Jaeger, execute:"
echo "  kubectl port-forward -n istio-system svc/tracing 16686:16686"
