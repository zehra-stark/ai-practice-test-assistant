#!/bin/bash

set -e

sudo chown -R ec2-user:ec2-user /home/ec2-user/pt-assistant

chmod -R 755 /home/ec2-user/pt-assistant

pkill -f streamlit || true

nohup /home/ec2-user/.local/bin/streamlit run /home/ec2-user/pt-assistant/app.py \
  --server.port 8501 --server.address 0.0.0.0 > /home/ec2-user/pt-assistant/streamlit.log 2>&1 &

