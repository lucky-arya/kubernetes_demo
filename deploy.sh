set -e
NAME="kubernetes-demo-api"
USERNAME="shivam254r"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image to Docker Hub..."
docker push $IMAGE

echo "Applying Kubernetes manifests..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "getting pods..."
kubectl get pods

echo "getting services..."
kubectl get services

echo "fetching the main service details..."
kubectl describe service $NAME-service

echo "Deployment and Service created successfully!"