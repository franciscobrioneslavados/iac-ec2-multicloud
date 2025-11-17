ENV ?= dev
DIR = environments/$(ENV)

init:
	@echo "Inicializando Terraform en $(ENV)..."
	cd $(DIR) && terraform init

validate:
	@echo "Validando la configuración de Terraform en $(ENV)..."
	cd $(DIR) && terraform validate

plan:
	@echo "Generando el plan de infraestructura para $(ENV)..."
	cd $(DIR) && terraform plan --out tfplan --var-file="$(ENV).tfvars"

apply:
	@echo "Aplicando la infraestructura en $(ENV)..."
	cd $(DIR) && terraform apply "tfplan"

destroy:
	@echo "Destruyendo la infraestructura en $(ENV)..."
	cd $(DIR) && terraform destroy -auto-approve --var-file="$(ENV).tfvars

output:
	@echo "Outputs de Terraform:"
	cd $(DIR) && terraform output

ssh-azure:
	@echo "Conectando a la VM Azure..."
	@IP=$$(terraform -chdir=environments/dev output -raw azure_vm_public_ip_address); \
	KEY=$$(terraform -chdir=environments/dev output -raw key_name); \
	echo "Limpiando llave antigua de known_hosts..."; \
	ssh-keygen -R $$IP >/dev/null 2>&1; \
	echo "ssh -i $(DIR)/$$KEY azureuser@$$IP"; \
	ssh -i $(DIR)/$$KEY azureuser@$$IP

ssh-aws-frontend:
	@echo "Conectando a AWS Frontend..."
	@CMD=$$(terraform -chdir=$(DIR) output -json ssh_connect_aws_instance | jq -r .aws_frontend); \
	IP=$$(terraform -chdir=$(DIR) output -json public_ip_aws_instance | jq -r .aws_frontend); \
	echo "Limpiando llave antigua de known_hosts..."; \
	ssh-keygen -R $$IP >/dev/null 2>&1; \
	REAL_CMD=$$(echo $$CMD | sed "s|-i |-i $(DIR)/|"); \
	echo "Ejecutando: $$REAL_CMD"; \
	$$REAL_CMD

ssh-aws-haproxy:
	@echo "Conectando a AWS Frontend..."
	@CMD=$$(terraform -chdir=$(DIR) output -json ssh_connect_aws_instance | jq -r .aws_haproxy); \
	IP=$$(terraform -chdir=$(DIR) output -json public_ip_aws_instance | jq -r .aws_haproxy); \
	echo "Limpiando llave antigua de known_hosts..."; \
	ssh-keygen -R $$IP >/dev/null 2>&1; \
	REAL_CMD=$$(echo $$CMD | sed "s|-i |-i $(DIR)/|"); \
	echo "Ejecutando: $$REAL_CMD"; \
	$$REAL_CMD
