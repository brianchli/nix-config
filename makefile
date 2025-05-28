
.PHONY: update deploy

default: deploy

update:
	nix flake update --flake .

deploy:
	sudo darwin-rebuild switch --flake .
