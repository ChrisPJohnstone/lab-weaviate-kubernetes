# Weaviate Kubernetes Lab

A lab project for me to play with [weaviate](https://weaviate.io/) in [kubernetes](https://kubernetes.io/)

Supports two paths for deployment
- Helm
  ```sh
  make helm
  ```
  - Follow config [`yaml/helm-values.yaml`](./yaml/helm-values.yaml)
- TODO: Operator & CR

## Usage

- Pre-Requisites
  - [minikube](https://minikube.sigs.k8s.io/)
  - [helm](https://helm.sh/) for helm version
  - [kubectl](https://github.com/kubernetes/kubectl) for operator version
