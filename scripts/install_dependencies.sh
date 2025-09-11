#!/bin/bash

set -e

# Update system and install Python 3 and pip
sudo yum install -y python3 python3-pip

# Upgrade pip (installed with --user)
python3 -m pip install --upgrade --user pip

# Install project dependencies from requirements.txt
python3 -m pip install --user -r /home/ec2-user/pt-assistant/requirements.txt

