# Weaviate Kubernetes Lab

A lab project for me to play with [weaviate](https://weaviate.io/) in [kubernetes](https://kubernetes.io/)

This was originally supposed to support two paths for deployment

- Helm
  ```sh
  make helm
  ```
  - Follow config [`yaml/helm-values.yaml`](./yaml/helm-values.yaml)
- [Public Operator](https://github.com/weaviate/weaviate-operator)
  - This was moved to archive 2026-12-02
  - Doesn't build on my machine, might fork and try to fix

## Usage

- Pre-Requisites
  - [minikube](https://minikube.sigs.k8s.io/)
  - [helm](https://helm.sh/) for helm version
  - [kubectl](https://github.com/kubernetes/kubectl) for operator version
