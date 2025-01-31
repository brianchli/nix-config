CWD := $(shell pwd)
deploy:
	darwin-rebuild switch --flake .

