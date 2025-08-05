# Golden Image with Packer & Infrastructure with Terraform

This project automates the creation of a production-ready infrastructure by:
1. **Baking a Golden Image** with [Packer](https://developer.hashicorp.com/packer)  
   - Installs Docker and Docker Compose.
   - Clones a private repository using a Git Personal Access Token (PAT) passed via `stdin`.
   - Prepares a ready-to-run **LEMP** (Linux, Nginx, MySQL, PHP) stack with Certbot for SSL.
2. **Provisioning Infrastructure** with [Terraform](https://developer.hashicorp.com/terraform)  
   - Deploys the Golden Image to a cloud provider.
   - Outputs the server's **Public IP** for access.

---

## 🛠 Project Workflow

### 1. Bake the Golden Image with Packer
- **Purpose:** Create a pre-configured base image that contains everything needed to run your stack.
- **Included in Image:**
  - Docker
  - Docker Compose
  - Pre-configured LEMP stack with Certbot
  - Private repo fetched at build time
- **Steps:**
  1. Prepare your `packer.pkr.hcl` configuration.
  2. Run Packer to build the AMI (or equivalent image in your cloud).
  3. Pass your Git **PAT** securely via `stdin` when prompted.

---

### 2. Provision the Infrastructure with Terraform
- **Purpose:** Deploy the Golden Image in a reproducible, version-controlled way.
- **What Terraform Does:**
  - Creates the server from the baked image.
  - Opens necessary ports (`80`, `443`, `8081` for phpMyAdmin).
  - Outputs the **Public IP** for immediate access.

---

## 🔍 Accessing the Stack

Once deployed:
- **Web App:** `http://<PUBLIC_IP>` (or `https://<YOUR_DOMAIN>` after DNS + SSL setup)
- **phpMyAdmin:** `http://<PUBLIC_IP>:8081`

---

## ⚠ Known Limitation

Currently, **database import is manual**:
- After deployment, go to `http://<PUBLIC_IP>:8081` (phpMyAdmin).
- Login using the credentials from your `.env` or config file.
- Import the `.sql` database file manually.

---

## 📂 Repository Structure

project-root/
│
├── packer/ # Packer HCL + provisioning scripts
│ ├── install.sh # Installs Docker, Docker Compose, fetches private repo
│ └── packer.pkr.hcl
│
├── terraform/ # Terraform infrastructure code
│ ├── main.tf
│ ├── variables.tf
│ └── outputs.tf
│
└── README.md


---

If you want, I can also add **example diagrams** for the workflow and infrastructure so it’s visually clear how Packer and Terraform fit together.  
That would make this README much more beginner-friendly while still technical enough for engineers.

