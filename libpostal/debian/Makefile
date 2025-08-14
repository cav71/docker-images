# make build
IMAGE := libpostal.builder
PLATFORM := --platform linux/amd64 
RWD := /project
MOUNT := -v $(PWD):$(RWD) -w $(RWD)
USER := --user $(shell id -u):$(shell id -g)

# self-documentation magic: add ## after a target: and get a nice help
.PHONY: help
help: ## Display the list of available targets
	@grep -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[32m%-25s\033[0m %s\n", $$1, $$2}'
	@echo ""

.PHONY: image
image:  ## create builder image
	docker buildx build $(PLATFORM) -t $(IMAGE) . 

.PHONY: build
build: image  ## create libpostal tarball
	docker run --rm -ti $(USER) $(MOUNT) $(PLATFORM) $(IMAGE) ./build.postal.sh build

.PHONY: run
run:  ## run builder image
	docker run --rm -ti $(USER) $(MOUNT) $(PLATFORM) $(IMAGE) bash

.PHONY: run-root
run-root:  ## run builder image as root
	docker run --rm -ti $(MOUNT) $(PLATFORM) $(IMAGE) bash

.PHONY: clean
clean:  ## clean build artifacts
	rm -rf build/exe build/libpostal
	docker image rm $(IMAGE)

.PHONY: dist-clean
dist-clean:  ## removes all builds
	rm -rf build
