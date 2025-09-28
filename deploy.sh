set -e

NAME="kubernetes-demo-api"
USERNAME="developerlinus"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."

docker build -t $IMAGE .

echo "Pushing image to Docker Hub..."
docker push $IMAGE

echo "Applying kubernetes manifests"
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods..."
kubectl get pods

echo "Getting Services..."
kubectl get services

echo "Fetching main service..."
kubectl get services $NAME-service