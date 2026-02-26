# Terraform-azure


## Configuration du Backend (Bonus)

Le state de Terraform est stocké à distance sur un Azure Storage Account pour permettre la collaboration et la gestion des environnements.


### 1. Préparation de l'espace de stockage
Il faut éxecuter  les commandes suivantes avec l'Azure CLI pour créer les ressources nécessaires au backend :

```bash
# Créer le groupe de ressources pour le state
az group create --name rg-terraform-state --location francecentral

# Créer le compte de stockage (le nom doit être unique)
az storage account create --name sttfstate --resource-group rg-terraform-state --location francecentral --sku Standard_LRS

# Créer le container pour les fichiers .tfstate
az storage container create --name tfstate --account-name sttfstate
```

## Commandes Terraform :
```powershell
terraform init
# pour la  partie dev
terraform workspace new dev

# pour la partie prod
terraform workspace new prod

terraform workspace select dev
terraform plan
terraform apply

terraform workspace select prod
terraform plan
terraform apply
```

## Ansible:
  Le rôle `ansible/roles/docker_nginx` installe Docker, démarre le service, installe Nginx et déploie deux pages :
  - page servie par Nginx (port 80): "Hello Nginx"
  - page servie par Docker (port 8080): "Hello Docker"


### Accès SSH et Configuration Ansible
Note importante : L'adresse IP publique étant dynamique, vous devez mettre à jour le fichier ansible/inventory.ini avec la nouvelle IP générée par Terraform après chaque apply.

#### 1. Configuration de l'agent SSH
Pour permettre à Ansible de se connecter à la VM sans demander de mot de passe à chaque tâche, utilisez l'agent SSH :

```bash
# démarrer l'agent SSH
eval $(ssh-agent -s)

# ajouter la clé privée
ssh-add ~/.ssh/id_rsa

# vérifier que la clé est bien prise en compte
ssh-add -l
```



#### 2. Déploiement avec Ansible

Une fois l'IP mise à jour dans l'inventaire et la clé chargée :

```bash
# exécuter le playbook
ansible-playbook -i ansible/inventory.ini ansible/site.yml
```
