IMAGE := ronensh/os-demo

build:
	docker build -t $(IMAGE) .

push: build
	docker push $(IMAGE)

run:
	docker run -it --rm $(IMAGE)
