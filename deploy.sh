set -e

NAME="kubernetes-demo-api"
USERNAME="loyal06"

IMAGE="$USERNAME/$NAME:latest"


echo "Building the Docker image..."
docker build -t $IMAGE .

echo "Pushing the Docker image to Docker Hub..."
docker push $IMAGE

echo "Applying the Kubernetes manifest..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods..."
kubectl get pods -w

echo "Getting services..."
kubectl get services

echo "Fetching the service URL..."
kubectl get services $NAME-service 