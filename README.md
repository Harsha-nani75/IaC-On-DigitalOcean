
---

```markdown
# 🛠 Terraform + Ansible: DigitalOcean Infrastructure Project

This project offers a hands-on exploration of **Infrastructure as Code (IaC)** using **Terraform** and **Ansible**. You'll provision and configure a server on **DigitalOcean**, gaining practical skills with cloud infrastructure, automation, and configuration management.

**Project inspiration:** [IaC on DigitalOcean](https://roadmap.sh/projects/iac-digitalocean) — roadmap.sh project guide.  
:contentReference[oaicite:0]{index=0}

---

##  Project Overview

1. Use **Terraform** to provision a **DigitalOcean Droplet**, including:
   - Public IP address
   - SSH access
2. Optionally, use **Ansible** to configure the Droplet:
   - Install packages
   - Create users
   - Perform additional setup

Upon completion, you'll be familiar with:
- Terraform resource provisioning and outputs
- Managing cloud infrastructure as code
- Automating server configuration with Ansible

---

##  Project Structure

```

terraform-ansible-do/
├── terraform/
│   ├── provider.tf
│   ├── variables.tf
│   ├── main.tf
│   └── outputs.tf
├── ansible/
│   ├── inventory.ini
│   └── playbook.yml
└── README.md

````

---

##  Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads)
- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/index.html)
- (Optional) [doctl CLI](https://docs.digitalocean.com/reference/doctl) to retrieve your SSH key ID.

---

##  Step-by-Step Instructions

### 1. Terraform Setup

- Navigate to the `terraform/` directory.
- Create `terraform.tfvars`:
  ```hcl
  do_token   = "YOUR_DIGITALOCEAN_API_TOKEN"
  ssh_key_id = "YOUR_SSH_KEY_ID"
````

* Initialize and apply Terraform:

  ```bash
  terraform init
  terraform apply -auto-approve
  ```
* Terraform will output the Droplet's public IP.

### 2. Ansible Configuration

* Update `ansible/inventory.ini` with the Droplet's IP:

  ```ini
  [droplets]
  X.X.X.X ansible_user=root ansible_ssh_private_key_file=~/.ssh/id_rsa
  ```
* Run the playbook:

  ```bash
  ansible-playbook -i ansible/inventory.ini ansible/playbook.yml
  ```

### 3. Verification Steps

* SSH into the Droplet:

  ```bash
  ssh root@<droplet_ip>
  ```
* Confirm that:

  * Essential packages are installed (`git`, `curl`, `htop`)
  * The deploy user was created

---

## Stretch Goals

* Generate dynamic inventory from Terraform outputs automatically.
* Extend your Ansible playbook to install and configure web servers or applications.
* Create a CI/CD pipeline (e.g., GitHub Actions) to automate Terraform apply + Ansible runs.
* Explore further Ansible tasks: user accounts, firewall setup, application deployment, monitoring agents.

---

## References

* Roadmap project: [IaC on DigitalOcean](https://roadmap.sh/projects/iac-digitalocean)
  ([roadmap.sh][1])
* Terraform DigitalOcean provider documentation
* Ansible documentation and best practices

---

