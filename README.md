# Terraform Azure: Public + Private Subnets with SSH Jump (Bastion Pattern)

This project provisions a **secure Azure network topology** using Terraform, following a common **Bastion / Jump Host** pattern.

---

## ✨ What This Project Does

- Creates a **Virtual Network (VNet)** with two subnets:
  - **Public subnet**
  - **Private subnet**
- Applies **Network Security Groups (NSGs)** with strict rules:
  - Public subnet:
    - SSH (22) open to the internet
    - HTTP (8080) open to the internet
  - Private subnet:
    - SSH (22) allowed **only from the public subnet**
- Deploys **two Ubuntu virtual machines**:
  - **Public VM** with a Public IP (jump host)
  - **Private VM** with **no Public IP**
- Verifies a secure SSH chain:
  - Laptop → Public VM → Private VM

---

## 🏗 Architecture

```text
Internet
  |
  | TCP 22, 8080
  v
[ Public IP ]
      |
      v
VM: vm-public
Subnet: subnet-public (10.0.1.0/24)
NSG: nsg-public
      |
      | TCP 22 (allowed only from 10.0.1.0/24)
      v
VM: vm-private
Subnet: subnet-private (10.0.2.0/24)
NSG: nsg-private
```

---

## 🔐 Network Security Rules

### Public Subnet (nsg-public)
- Inbound TCP **22** from `0.0.0.0/0`
- Inbound TCP **8080** from `0.0.0.0/0`

### Private Subnet (nsg-private)
- Inbound TCP **22**
- Source restricted to: `10.0.1.0/24` (Public Subnet CIDR)

---

## 📋 Prerequisites

- Terraform installed
- Azure CLI installed and logged in:
  ```bash
  az login
  ```
- Permissions to create resources inside **existing Resource Group**:
  ```text
  rg-haim
  ```
- SSH key available locally (ED25519 recommended):
  ```bash
  ~/.ssh/id_ed25519.pub
  ```

---

## 🚀 Deploy

Copy the example variables file and set your own subscription ID (the real `terraform.tfvars` is git-ignored):

```bash
cp terraform.tfvars.example terraform.tfvars
```

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
```

---

## ✅ Verify Deployment

### 1️⃣ Validate Azure Resources

```bash
az network vnet list -g rg-haim -o table
az network nsg list -g rg-haim -o table
az vm list -g rg-haim -o table
```

---

### 2️⃣ SSH Chain Verification (Laptop → Public → Private)

#### Recommended SSH config (Laptop / WSL)

Add to `~/.ssh/config`:

```ssh
Host vm-public
  HostName <PUBLIC_IP>
  User azureuser
  IdentityFile ~/.ssh/id_ed25519
  ForwardAgent yes
```

Connect from your laptop:

```bash
ssh vm-public
```

From **Public VM**, connect to Private VM:

```bash
ssh azureuser@<PRIVATE_IP>
```

✔️ This confirms private VM access is possible **only via the public VM**.

---

### 3️⃣ Verify Public Access on Port 8080

On the **Public VM**:

```bash
python3 -m http.server 8080
```

From your laptop:

```bash
curl http://<PUBLIC_IP>:8080
```

You should receive an HTTP response.

---

## 🧹 Cleanup

To destroy all resources created by Terraform:

```bash
terraform destroy
```

---

## 📌 Notes

- This project follows **enterprise-style network isolation**
- Private VM is never exposed to the internet
- Architecture is suitable for:
  - Bastion hosts
  - Secure admin access
  - Internal services
  - DevOps / Cloud interviews

---

✅ **Ready for GitHub / GitLab showcase**
