# Q6 - Kubernetes kubectl

kubectl create deployment myapp --image=nginx:latest
kubectl get deployments
kubectl get pods

kubectl scale deployment myapp --replicas=3
kubectl scale deployment myapp --replicas=1

kubectl expose deployment myapp --port=80 --type=NodePort
kubectl get services

kubectl describe pod <pod-name>
kubectl logs <pod-name>

kubectl delete deployment myapp
kubectl delete service myapp

# deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: myapp
spec:
  replicas: 2
  selector:
    matchLabels:
      app: myapp
  template:
    metadata:
      labels:
        app: myapp
    spec:
      containers:
      - name: myapp
        image: nginx:latest
        ports:
        - containerPort: 80

kubectl apply -f deployment.yaml
kubectl get all
