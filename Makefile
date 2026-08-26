.PHONY: fmt validate plan apply

fmt:
	terraform -chdir=terraform/environment fmt -recursive

validate:
	terraform -chdir=terraform/environment validate

plan:
	terraform -chdir=terraform/environment plan

apply:
	terraform -chdir=terraform/environment apply -auto-approve
