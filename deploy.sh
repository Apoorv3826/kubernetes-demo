#!/usr/bin/env bash
set -e

NAME="kubernetes-demo-api"
SERVICE_NAME="devops-kubernetes-api-service"
USERNAME="apoorv203"
IMAGE="$USERNAME/$NAME:latest"

echo "🔨 Building Docker image..."
docker build -t $IMAGE .

echo "📤 Pushing image to Docker Hub..."
docker push $IMAGE

echo "☸️ Applying Kubernetes manifests..."
kubectl apply -f k8s/

echo "🔄 Restarting deployment to pull latest image..."
kubectl rollout restart deployment $NAME

echo "⏳ Waiting for pods to be ready..."
kubectl rollout status deployment $NAME

echo "📦 Pods:"
kubectl get pods

echo "🌐 Services:"
kubectl get services

echo "🔗 Service Endpoints:"
kubectl get endpoints $SERVICE_NAME

echo "🚀 Access URL:"
minikube service $SERVICE_NAME
