IMAGE := ronensh/os-demo

setup-buildx:
	docker buildx create --name multibuilder --use
	docker buildx inspect --bootstrap

build:
	docker build -t $(IMAGE) .

push: build
	docker buildx build --platform linux/amd64,linux/arm64 -t $(IMAGE) . --push

run:
	docker run -it --rm $(IMAGE)
