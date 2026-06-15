$ErrorActionPreference = "Stop"

$ProfileName = "notificator-lab"
$Namespace = "lab"

Write-Host "Starting Minikube profile: $ProfileName"

minikube start `
  -p $ProfileName `
  --driver=docker `
  --cpus=4 `
  --memory=8192 `
  --disk-size=30g

Write-Host "Enabling Minikube addons"

minikube addons enable ingress -p $ProfileName
minikube addons enable metrics-server -p $ProfileName
minikube addons enable dashboard -p $ProfileName

Write-Host "Creating namespace: $Namespace"

kubectl create namespace $Namespace --dry-run=client -o yaml | kubectl apply -f -

Write-Host "Switching current kubectl context namespace to: $Namespace"

kubectl config set-context --current --namespace=$Namespace

Write-Host "Cluster status"

kubectl get nodes
kubectl get pods -A
kubectl get ns

Write-Host "Minikube profile '$ProfileName' is ready"