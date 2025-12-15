
# Kubernetes Pod & Service Example

This is a minimal Kubernetes example using a Pod running nginx and a Service exposing it internally.

## Apply:
kubectl apply -f pod.yaml
kubectl apply -f service.yaml

## Test:
kubectl get pods
kubectl get svc
