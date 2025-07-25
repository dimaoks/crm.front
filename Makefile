-include .env

docker@build:
	docker --log-level=debug build --pull --file=docker/Dockerfile --platform linux/amd64 --tag=${DOCKER_REGISTRY}/proxima-crm-platform-adt:${TAG} .

docker@push:
	docker push ${DOCKER_REGISTRY}/proxima-crm-platform-adt:${TAG}

docker@build-extract:
	docker --log-level=debug build --pull --file=docker/Dockerfile . --target build-out -o ./.build-web


