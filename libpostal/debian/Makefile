# make build
IMAGE := libpostal.builder
IMAGE1 := libpostal.python
IMAGE2 := cavallo71/postal.demo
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
	docker run --rm -ti $(USER) $(MOUNT) $(PLATFORM) --entrypoint bash $(IMAGE2)

.PHONY: python-image
python-image:
	docker buildx build $(PLATFORM) -t $(IMAGE1) -f Dockerfile.python .

.PHONY: python
python: python-image  ## build python wheel
	docker run --rm -ti $(USER) $(MOUNT) $(PLATFORM) $(IMAGE1) ./build.pypostal.sh build

.PHONY: demo
demo:
	docker buildx build $(PLATFORM) -t $(IMAGE2) -f Dockerfile.demo .

.PHONY: clean
clean:  ## clean build artifacts
	rm -rf build/exe build/libpostal
	docker image rm $(IMAGE)

.PHONY: dist-clean
dist-clean:  ## removes all builds
	rm -rf build
