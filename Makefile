IMAGE_NAME := shrink-vm

.PHONY: all
all: build

.PHONY: build
build:
	@docker build -t $(IMAGE_NAME) .

.PHONY: clean
clean:
	@docker rmi $(IMAGE_NAME)
