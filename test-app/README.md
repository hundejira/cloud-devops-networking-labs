# test-app (Flask)

Endpoints:
- GET /health  -> ok
- GET /hello   -> Hello from <hostname>!
- GET /info    -> JSON info

## Run locally
python -m venv .venv
source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt
python app.py
curl http://localhost:5000/health
curl http://localhost:5000/hello

## Run with Docker
docker build -t test-app:latest .
docker run --rm -p 5000:5000 test-app:latest
curl http://localhost:5000/hello

## Run on Kubernetes (local cluster like kind/minikube)
# Make sure the image is available to your cluster:
# - kind: kind load docker-image test-app:latest
# - minikube: eval $(minikube docker-env) then docker build ...

kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

kubectl get pods
kubectl get svc

# Quick test:
kubectl port-forward svc/test-app-svc 8080:80
curl http://localhost:8080/hello

