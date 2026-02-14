# 🚀 AWS 3-Tier Architecture Project (Terraform + Terragrunt)

This project demonstrates a **production-style 3-tier architecture** deployed on **AWS** using **Terraform and Terragrunt**, with a **React frontend**, **Node.js backend**, and **MySQL RDS database**.

The goal of this project is to showcase **real-world DevOps practices**, including infrastructure modularization, secure networking, automated provisioning, and service isolation.

---

## 🏗️ Architecture Overview

User / Browser
|
v
Application Load Balancer (ALB)
|
v
Public EC2 (Nginx + React Frontend)
|
| /api (Reverse Proxy)
v
Private EC2 (Node.js Backend + PM2)
|
v
Amazon RDS (MySQL)

### Key Design Principles

- Backend and database are **not publicly accessible**
- All traffic enters via **ALB**
- **Nginx** handles frontend hosting and API reverse proxy
- Backend runs in **private subnet**
- Database access restricted via **Security Groups**

---

## 🧰 Tech Stack

### Infrastructure

- **AWS** (VPC, EC2, ALB, RDS, Security Groups)
- **Terraform** (IaC)
- **Terragrunt** (environment & dependency management)

### Application

- **Frontend**: React (Vite)
- **Backend**: Node.js (Express)
- **Process Manager**: PM2
- **Database**: MySQL (Amazon RDS)
- **Web Server**: Nginx

---

## 📁 Project Structure

terraform-3tier/
├── terraform-modules/
│ ├── vpc/
│ ├── security-groups/
│ ├── ec2/
│ │ ├── userdata/
│ │ │ ├── backend.sh
│ │ │ └── frontend.sh
│ │ ├── main.tf
│ │ ├── variables.tf
│ │ └── outputs.tf
│ ├── rds/
│ └── alb/
│
├── envs/
│ └── dev/
│ ├── vpc/
│ ├── security-groups/
│ ├── ec2/
│ ├── rds/
│ └── alb/
│
└── README.md

---

## 🔐 Networking & Security

- **VPC** with:
    - 2 Public Subnets
    - 2 Private Subnets
    - Internet Gateway
    - NAT Gateway
- **Security Groups**:
    - Frontend SG: HTTP (80), SSH
    - Backend SG: Port 5000 (only from frontend SG)
    - RDS SG: Port 3306 (only from backend SG)

---

## ⚙️ Automation with User Data

### Backend EC2 (`backend.sh`)

- Installs Node.js, MySQL client, PM2
- Clones backend repository
- Installs dependencies
- Waits for RDS availability
- Creates database and tables (`IF NOT EXISTS`)
- Starts backend using PM2

### Frontend EC2 (`frontend.sh`)

- Installs Node.js and Nginx
- Builds React application
- Deploys static files to `/var/www/html`
- Configures Nginx for:
    - React SPA routing
    - `/api` reverse proxy to private backend

---

## 🔁 Infrastructure Dependency Flow

---

## 🔐 Networking & Security

- **VPC** with:
    - 2 Public Subnets
    - 2 Private Subnets
    - Internet Gateway
    - NAT Gateway
- **Security Groups**:
    - Frontend SG: HTTP (80), SSH
    - Backend SG: Port 5000 (only from frontend SG)
    - RDS SG: Port 3306 (only from backend SG)

---

## ⚙️ Automation with User Data

### Backend EC2 (`backend.sh`)

- Installs Node.js, MySQL client, PM2
- Clones backend repository
- Installs dependencies
- Waits for RDS availability
- Creates database and tables (`IF NOT EXISTS`)
- Starts backend using PM2

### Frontend EC2 (`frontend.sh`)

- Installs Node.js and Nginx
- Builds React application
- Deploys static files to `/var/www/html`
- Configures Nginx for:
    - React SPA routing
    - `/api` reverse proxy to private backend

---

## 🔁 Infrastructure Dependency Flow

VPC
↓
Security Groups
↓
RDS
↓
EC2
↓
ALB

Terragrunt ensures:

- Correct apply order
- Correct destroy order
- No circular dependencies

---

## 🚀 Deployment Steps

### Initialize & Apply

```bash

cd .\envs\dev\
cd vpc
terragrunt apply
cd ../
cd .\security-groups\
terragrunt apply
cd ../
cd rds
terragrunt apply
cd ../
terragrunt run --all apply

# Destroy Infrastructure

terragrunt run-all destroy
```

👤 Author

Pranay Garai
DevOps / Cloud Engineer
