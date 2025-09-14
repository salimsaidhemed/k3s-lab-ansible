# K3s Lab Ansible Setup

This repository contains Ansible playbooks and roles to provision a **lightweight Kubernetes (K3s) cluster** in a local VirtualBox lab environment.  
It is designed for **CKA/CKAD preparation** and uses **roles** for clean separation between master and worker configuration.

---

## 🚀 Features
- Automatic installation of **K3s server (master)**.
- Automatic joining of **K3s agents (workers)** using the master’s token.
- Configurable inventory for multiple lab setups.
- Modular role structure for reusability and clarity.

---

## 📂 Structure
- `inventory/hosts.ini` – defines lab hosts (`master` and `workers`).
- `playbooks/master.yml` – provisions the K3s master node.
- `playbooks/workers.yml` – provisions worker nodes and joins them to the cluster.
- `roles/k3s-master/` – role for setting up the master node.
- `roles/k3s-worker/` – role for joining worker nodes.

---

## 🖥️ Lab Network Example
| Host               | IP            | Role   |
|--------------------|--------------|--------|
| k8smaster.local.lab | 192.168.15.3 | Master |
| nod01.local.lab     | 192.168.15.4 | Worker |
| node02.local.lab    | 192.168.15.5 | Worker |
| host.local.lab      | 192.168.15.2 | Control/Host |

---

## 🏗️ K3s Lab Architecture

```mermaid
graph LR
    Host["host.local.lab<br>192.168.15.2"] ---|SSH/Ansible| Master["k8smaster.local.lab<br>192.168.15.3"]
    Master ---|K3s Control Plane| Worker1["nod01.local.lab<br>192.168.15.4"]
    Master ---|K3s Control Plane| Worker2["node02.local.lab<br>192.168.15.5"]
    Master ---|Bind9 DNS| Worker1
    Master ---|Bind9 DNS| Worker2
    Master ---|Bind9 DNS| Host
```

## 🔧 Usage
### 1. Install Dependencies
Ensure you have Ansible installed on your **host machine**:
```bash
sudo apt update
sudo apt install -y ansible

