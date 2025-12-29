#!/bin/bash

echo "========================================"
echo "Fazendo deploy da aplicação"
echo "========================================"

# Criar namespace
echo ""
echo "1. Criando namespace..."
kubectl apply -f kubernetes/namespace.yaml

# Deploy dos serviços
echo ""
echo "2. Fazendo deploy dos serviços..."
kubectl apply -f kubernetes/frontend-deployment.yaml
kubectl apply -f kubernetes/backend-deployment.yaml
kubectl apply -f kubernetes/data-service-deployment.yaml

# Deploy das configurações do Istio
echo ""
echo "3. Aplicando configurações do Istio..."
kubectl apply -f kubernetes/gateway.yaml
kubectl apply -f kubernetes/virtualservices.yaml
kubectl apply -f kubernetes/destinationrules.yaml

# Aguardar os pods ficarem prontos
echo ""
echo "4. Aguardando pods ficarem prontos..."
kubectl wait --for=condition=ready pod -l app=frontend -n demo-istio --timeout=120s
kubectl wait --for=condition=ready pod -l app=backend -n demo-istio --timeout=120s
kubectl wait --for=condition=ready pod -l app=data-service -n demo-istio --timeout=120s

echo ""
echo "✅ Deploy concluído!"
echo ""
echo "Para acessar a aplicação, execute:"
echo "  kubectl port-forward -n demo-istio svc/frontend 8080:5000"
echo ""
echo "Para acessar via Istio Ingress Gateway:"
INGRESS_HOST=$(kubectl get po -l istio=ingressgateway -n istio-system -o jsonpath='{.items[0].status.hostIP}')
INGRESS_PORT=$(kubectl -n istio-system get service istio-ingressgateway -o jsonpath='{.spec.ports[?(@.name=="http2")].nodePort}')
echo "  http://$INGRESS_HOST:$INGRESS_PORT"
