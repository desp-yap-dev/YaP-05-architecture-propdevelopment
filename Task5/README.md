1. kubectl apply -f .\services.yaml
2. kubectl apply -f .\non-admin-api-allow.yaml
3. Можно проверять доступность. Например: 
kubectl get pods --show-labels
kubectl exec -it <нужный под> -- sh
curl <нужный сервис>