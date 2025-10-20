# Task 2: Spring Boot REST API with MongoDB on Kubernetes

## Overview
This project demonstrates a microservice architecture using a Spring Boot REST API connected to MongoDB, all deployed on Kubernetes. The backend is fully containerized with Docker and includes Kubernetes manifests for automated deployment, service exposure, and persistent data storage.

## Features
- Spring Boot application providing RESTful APIs for managing tasks
- MongoDB for persistent backend storage (Community Edition)
- Dockerized microservices for consistency and portability
- Kubernetes manifests: Deployments, Services, Persistent Volume Claims
- Environment-variable driven configuration (no hardcoded DB URIs)
- Example API requests and responses

## Prerequisites
- Java 17 (or higher)
- Maven build tool
- Docker (local or cloud registry access)
- Kubernetes cluster (Minikube, Docker Desktop, or cloud)
- kubectl configured for your cluster

## Project Structure
- `src/` — Spring Boot application source code
- `Dockerfile` — Docker build instructions for API container
- `app-deployment.yaml` — K8s manifest for the API deployment and service
- `mongodb-deployment.yaml` — K8s manifest for MongoDB deployment/storage/service
- `README.md` — This file

## Getting Started

### 1. Build and Dockerize:
```bash
mvn clean package
docker build -t yourdockerhubusername/taskapi:latest .
docker push yourdockerhubusername/taskapi:latest
```

### 2. Deploy MongoDB and Application to Kubernetes
```bash
kubectl apply -f mongodb-deployment.yaml
kubectl apply -f app-deployment.yaml
```

### 3. Access the API
- **Via NodePort:**  
  `http://<minikube-ip>:30080/tasks`

## Configuration

- MongoDB URI is **injected via environment variable** in the deployment spec:
  ```
  spring.data.mongodb.uri=${MONGODB_URI}
  ```
- Persists task data with a Kubernetes PersistentVolumeClaim

## Example API Usage

**Add a Task:**
```http
PUT /tasks
Content-Type: application/json
{
  "title": "New Task",
  "description": "Task detail"
}
```
<img width="856" height="734" alt="Screenshot 2025-10-19 223119" src="https://github.com/user-attachments/assets/af1428cd-c283-481d-9a0d-4b47d0ae459d" />

**Get All Tasks:**
```http
GET /tasks
```

## Troubleshooting

- If NodePort is not accessible, use `kubectl port-forward`.
- Check application logs with `kubectl logs <pod-name>`.
- Ensure that the Docker image is updated and pushed before redeploying.





## Outputs

### 1. Pods Running
```bash
kubectl get pods
```
<img width="575" height="70" alt="Screenshot 2025-10-19 174405" src="https://github.com/user-attachments/assets/162e2f75-5f61-47a6-9012-a23f6a762939" />


### 2. Services
```bash
kubectl get svc
```
<img width="814" height="132" alt="Screenshot 2025-10-19 174740" src="https://github.com/user-attachments/assets/6a79ce75-5dbf-4d34-97e1-fc7152219908" />


### 3. Application Logs
```bash
kubectl logs taskapi-569dc55cbd-kw4dw
```

<img width="1449" height="332" alt="image" src="https://github.com/user-attachments/assets/fddc2160-aa00-47bc-9189-3d75f964bbae" />


***

