# iac-ec2-multicloud

Infraestructura Multicloud creada con **Terraform**, desplegando máquinas virtuales en **AWS (EC2)** y **Azure VM**, y utilizando **HAProxy** como balanceador de carga entre ambas nubes.  
Todo el aprovisionamiento inicial de cada VM se realiza mediante **Cloud-Init**, incluyendo Nginx y paneles HTML dinámicos basados en metadatos de cada proveedor.

---

## Características principales

- **Multicloud real**: una instancia EC2 en AWS y una VM en Azure.
- **HAProxy como balanceador de carga**, apuntando a ambas máquinas (AWS + Azure).
- **Cloud-Init avanzado** en los tres servidores:
  - AWS EC2 → Nginx + Dashboard de metadatos (IMDSv2)
  - Azure VM → Nginx + Dashboard de metadatos (IMDS)
  - AWS EC2 HAProxy → configuración dinámica del backend generada desde Terraform
- **Infraestructura como código (IaC)** 100% reproducible.
- Manejo de llaves SSH automatizado.
- **Makefile** para simplificar todos los comandos.

## Diagrama
<img width="372" height="464" alt="image" src="https://github.com/user-attachments/assets/82ed8cff-ab9e-4290-ac0c-69107baf6c88" />


## Cómo desplegar la infraestructura

### Init

```make init```

### Validar

```make validate```

### Planificar

```make plan```

### Aplicar el despliegue

```make apply```

### Obtener los outputs

```make output```

### Conectar a Azure VM

```make ssh-azure```

### Conectar a AWS Frontend

```make ssh-aws-frontend```

### Conectar al HAProxy en AWS

```make ssh-aws-haproxy```
