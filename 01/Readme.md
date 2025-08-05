terraform-azure-platform/
├── main.tf
├── variables.tf
├── outputs.tf
├── backend.tf
├── environments/
│   ├── dev.tfvars
│   ├── stage.tfvars
│   └── prod.tfvars
├── modules/
│   ├── resource_group/
│   ├── network/
│   ├── nsg/
│   ├── vm/                  # optional: Web-VM oder App Service
│   └── keyvault/
├── README.md
