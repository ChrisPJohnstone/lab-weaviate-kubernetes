NAMESPACE ?= "weaviate"

.DEFAULT_GOAL := weaviate
.PHONY: all cluster clean

cluster:
	@minikube status || minikube start

weaviate: cluster
	helm upgrade --install "weaviate" weaviate/weaviate \
		--namespace "$(NAMESPACE)" --create-namespace \
		--values "values.yaml"

clean:
	minikube delete
