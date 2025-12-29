#!/bin/bash

echo "Abrindo dashboards..."

# Abrir Kiali
echo "Abrindo Kiali..."
kubectl port-forward -n istio-system svc/kiali 20001:20001 > /dev/null 2>&1 &
KIALI_PID=$!

echo "✅ Kiali disponível em: http://localhost:20001"
echo ""
echo "Pressione Ctrl+C para parar todos os port-forwards"

# Manter o script rodando
wait $KIALI_PID
