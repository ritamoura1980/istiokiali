# PowerShell Script para deploy da aplicação

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Fazendo deploy da aplicação" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Criar namespace
Write-Host "`n1. Criando namespace..." -ForegroundColor Yellow
kubectl apply -f kubernetes\namespace.yaml

# Deploy dos serviços
Write-Host "`n2. Fazendo deploy dos serviços..." -ForegroundColor Yellow
kubectl apply -f kubernetes\frontend-deployment.yaml
kubectl apply -f kubernetes\backend-deployment.yaml
kubectl apply -f kubernetes\data-service-deployment.yaml

# Deploy das configurações do Istio
Write-Host "`n3. Aplicando configurações do Istio..." -ForegroundColor Yellow
kubectl apply -f kubernetes\gateway.yaml
kubectl apply -f kubernetes\virtualservices.yaml
kubectl apply -f kubernetes\destinationrules.yaml

# Aguardar os pods ficarem prontos
Write-Host "`n4. Aguardando pods ficarem prontos..." -ForegroundColor Yellow
kubectl wait --for=condition=ready pod -l app=frontend -n demo-istio --timeout=120s
kubectl wait --for=condition=ready pod -l app=backend -n demo-istio --timeout=120s
kubectl wait --for=condition=ready pod -l app=data-service -n demo-istio --timeout=120s

Write-Host "`n✅ Deploy concluído!" -ForegroundColor Green
Write-Host "`nPara acessar a aplicação, execute:" -ForegroundColor Cyan
Write-Host "  kubectl port-forward -n demo-istio svc/frontend 8080:5000" -ForegroundColor White
Write-Host "`nPara acessar via Istio Ingress Gateway:" -ForegroundColor Cyan
$INGRESS_HOST = kubectl get po -l istio=ingressgateway -n istio-system -o jsonpath='{.items[0].status.hostIP}'
$INGRESS_PORT = kubectl -n istio-system get service istio-ingressgateway -o jsonpath='{.spec.ports[?(@.name=="http2")].nodePort}'
Write-Host "  http://$($INGRESS_HOST):$($INGRESS_PORT)" -ForegroundColor White
