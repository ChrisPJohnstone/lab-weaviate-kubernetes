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
- Start cluster, deploy weaviate & generator with [`Makefile`](./Makefile)
  ```sh
  make
  ```

## Scripts

> [!NOTE]
> The primary purpose of these notes is to document the CLI for me but they can be run directly

- Install [weaviate-cli](https://github.com/weaviate/weaviate-cli) in virtual env
  ```sh
  [[ ! -d ".venv" ]] && python3 -m venv .venv
  [[ -z "${VIRTUAL_ENV}" ]] && source .venv/bin/activate
  pip install weaviate-cli
  ```
- Run port forwarding - this needs to be running so requires a second terminal
  ```sh
  make port-forward
  ```
- Get list of collections
  ```sh
  ./scripts/get_collections
  ```
- Get list of records
  ```sh
  ./scripts/get_records
  ```
- Vector search
  ```sh
  ./scripts/vector_search
  ```
