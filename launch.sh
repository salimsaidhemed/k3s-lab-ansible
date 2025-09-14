#!/usr/bin/env bash
set -e

# Variables
VENV_DIR=".venv"

# Create venv if missing
if [ ! -d "$VENV_DIR" ]; then
    echo "[INFO] Creating Python virtual environment..."
    python3 -m venv "$VENV_DIR"
fi

# Activate venv
source "$VENV_DIR/bin/activate"

# Upgrade pip
pip install --upgrade pip

# Install ansible & ansible-core if not present
pip install ansible ansible-core

# Run the playbook
echo "[INFO] Running Ansible playbook..."
ansible-playbook -i inventories/hosts playbooks/site.yml
