NAMESPACE 			?= weaviate
HELM_RELEASE_NAME	?= weaviate
YAML_DIR			?= ./yaml

.DEFAULT_GOAL := cluster
.PHONY: cluster helm clean-helm clean

cluster:
	@minikube status || minikube start

helm: cluster
	helm upgrade --install "$(HELM_RELEASE_NAME)" "weaviate/weaviate" \
		--namespace "$(NAMESPACE)" --create-namespace \
		--values "$(YAML_DIR)/helm-values.yaml"

clean-helm:
	helm uninstall "$(HELM_RELEASE_NAME)" --namespace "$(NAMESPACE)"

clean:
	minikube delete
