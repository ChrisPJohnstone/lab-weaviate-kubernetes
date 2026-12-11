CONTAINER_ENGINE	?= podman
IMAGE_NAME			?= localhost/weaviate-generator:dev
NAMESPACE			?= weaviate
HELM_RELEASE_NAME	?= weaviate
WEAVIATE_PORT		?= 80
WEAVIATE_GRPC_PORT	?= 50051
YAML_DIR			?= ./yaml

.PHONY: all clean
all: generator
clean: clean-cluster clean-generator-image

.PHONY: cluster clean-cluster
cluster:
	@minikube status || minikube start

clean-cluster:
	minikube delete

.PHONY: weaviate clean-weaviate
weaviate: cluster
	helm upgrade --install "$(HELM_RELEASE_NAME)" "weaviate/weaviate" \
		--namespace "$(NAMESPACE)" --create-namespace \
		--values "$(YAML_DIR)/helm-values.yaml"
	sleep 10
	kubectl -n $(NAMESPACE) wait "pod/weaviate-0" --for condition=ready \
		--timeout 180s

clean-weaviate:
	helm uninstall "$(HELM_RELEASE_NAME)" --namespace "$(NAMESPACE)"

.PHONY: generator-image clean-generator
generator-image:
	make -C generator image

clean-generator-image:
	make -C generator clean

.PHONY: generator clean-generator
generator: generator-image weaviate
	$(CONTAINER_ENGINE) save $(IMAGE_NAME) | minikube image load -
	kubectl apply -f yaml/generator.yaml

clean-generator:
	kubectl delete deployment generator --ignore-not-found
    # TODO: Come up with something better than sleep
	@if minikube image ls | grep -q localhost; then \
        sleep 3; \
		minikube image rm $(IMAGE_NAME); \
	fi

port-forward:
	kubectl -n $(NAMESPACE) port-forward pod/weaviate-0 8080:8080 50051:50051
